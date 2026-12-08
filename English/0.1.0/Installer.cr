class Target < ISM::VirtualSoftware

    def deploy
        super

        usingGlibc = component("C-Library").uniqueDependencyIsEnabled("@ProgrammingTools-Main:Glibc")

        if usingGlibc
            if option("Britain")
                runLocaledefCommand("--no-archive --prefix=#{builtSoftwareDirectoryPath} -i en_GB -f UTF-8 en_GB.UTF-8")
            end

            if option("USA")
                runLocaledefCommand("--no-archive --prefix=#{builtSoftwareDirectorybuiltSoftwareDirectoryPath} -i en_US -f UTF-8 en_US.UTF-8")
            end
        end
    end

end
