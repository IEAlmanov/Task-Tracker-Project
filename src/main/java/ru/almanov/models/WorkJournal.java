package ru.almanov.models;

import lombok.*;

@Getter
@Setter
@AllArgsConstructor
@NoArgsConstructor
@Builder
@EqualsAndHashCode
@ToString
public class WorkJournal {
    private int id;
    private int projectId;
    private int userId;
    private int hoursCount;
    private String resultOfWork;
    private String workDate;
}
