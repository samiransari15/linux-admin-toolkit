                              #===================================
                                             #Toolkit
                              #===================================
                                  system_information() {
echo "System information"
echo "==================="
echo "Hostname : $(hostname)"
echo "current user :$(whoami)"
echo "Date : $(date)"
echo "IP Details : $(ip a)"
 }


user_management() {
	echo "1 Create User"
	echo "2 Delete User"
	echo "3 Modify User"

	read -p "enter your choice : " choice
	case $choice in
		1)
			read -p "Enter username: " username
			useradd "$username"
			if [ $? -eq 0 ]
			then
				echo "User created successfully."
			else
				echo "failed to create create user."

			fi
			;;

		2)
			read -p "Enter username : " username
			userdel "$username" 
			if [ $? -eq 0 ]
			then 
				echo "User deleted successfully"
			else
				echo "failed to deleted successfully"

			fi
			;;

		3)      read -p "Enter the username : " username 
			
			echo "1. change shell"
			echo "2. add to wheel group"

			read -p "choose option :" option 

			case $option in 
				1) 
					usermod -s /bin/bash "$username"
					;;
				2)
					usermod -G wheel "$username"
					;;
				*)
				        echo "Invalid option"
					;;

				esac
				;;

		*)
			echo "Invalid choice"
			;;
	esac 
}


backup_directory() {
read -p "enter the source directory : " source 

read -p "enter the destination directory : " destination 

if [ -d "$source" ]
then 
	mkdir -p "$destination"

	tar -czf "$destination/backup_$(date +%F_%H-%M-%S).tar.gz" "$source"
	echo "backup completed"
else
	echo "source directory does not exist"
fi
}

service_management() {

	read -p "service name : " service 
	echo "1. start"
	echo "2. stop"
	echo "3. status"
	echo "4. status"
	
	read -p "choose " option 

	case $option in 
		1)
			systemctl status "$service"
			;;
		2)
		
	            	systemctl stop "$service"
			;;
		3)
			systemctl restart "$service"
			;;
		4)
			systemctl start "$service"
			;;
		*)
			echo "Invalid Choice"
			;;
	esac

}

disk_usage() {
echo "disk usage"
df -h 

usage=$(df / | awk 'NR==2 {gsub("%","", $5); print $5}') 

if [ "$usage" -ge 80 ]
then 
	echo "warning disk usage is greater then 80%"

else 
	echo "disk usage is normal"

fi

}

memory_usage() {
	echo "Memory Information"
	free -h 

}

search_file() {

	read -p "enter the filename:" filename 
	find / -name "$filename" 2>/dev/null

}
#=========================Main Program=========================#
echo "1. system_information"
echo "2. user_management"
echo "3. backup_directory"
echo "4. service_management"
echo "5. disk_usage"
echo "6. memory_usage"
echo "7. search_file"
echo "8. Exit"

read -p "choose the number " number

case $number in 
	1) system_information
		;;
	2) user_management
		;;
	3) backup_directory
		;;
	4) service_management
		;;
	5) disk_usage
		;;
	6) memory_usage
		;;
	7) search_file
		;;
	8) echo "good luck"
		exit 0
		;;
	*)
		echo "invalid option" 
		;;
esac
