package ru.almanov.models;

import lombok.*;

@Getter
@Setter
@AllArgsConstructor
@NoArgsConstructor
@Builder
@EqualsAndHashCode
@ToString
public class User {
    private int id;
    private String login;
    private String password;
    private String firstName;
    private String lastName;
    private String role;
}
