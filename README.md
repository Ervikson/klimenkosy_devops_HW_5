Task 1

Проект инициализировал:
![alt text](img/task_1/HW_5_1_apply.png)

Группы безопасности:
![alt text](img/task_1/HW_5_1_security_1.png)
***
![alt text](img/task_1/HW_5_1_security_2.png)
***
![alt text](img/task_1/HW_5_1_security_3.png)

Task 2

Создал 2 ВМ при помощи count loop, при этом использовал ${count.index + 1}, чтобы на каждой итерации к индексу прибавлялась единица, следовательно ВМ создаются не с 0, а с 1
![alt text](img/task_2/HW_5_2_1_count.png)

Накинул SG:
web-1
![alt text](img/task_2/HW_5_2_1_security-web-1.png)

web-2
![alt text](img/task_2/HW_5_2_1_security-web-2.png)

Далее, при помощи for each создал ВМ под БД, с помощью ddepends_on  = [yandex_compute_instance.vm] настроил зависимости от создания ВМ web, так же, "поигрался" с outputs, хотел сделать, чтобы инфа по web-1 и web-2 была на первом месте, а не по алфавиту, попробовал так же, через depends_on, но что-то пошло не так, по итогу просто вывел более подробную инфу по созданным инстансам:
![alt text](img/task_2/HW_5_2_2-for_each.png)

YC:
![alt text](img/task_2/HW_5_2_2-for_each_2.png)

Task 3

Создал 3 диска:
![alt text](img/task_3/HW_5_3-disks.png)

И одну ВМ в том же файле конфигурации без использования count или for_each:
![alt text](img/task_3/HW_5_3_storage_VM.png)

Task 4

Выполнил условия, описанные в задании:
![alt text](img/task_4/HW_5_4_ansible.png)

Скрин файла:
![alt text](img/task_4/inventory.ini.png)