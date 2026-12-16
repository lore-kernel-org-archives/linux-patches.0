Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434992;
	b=zu2Wo4uvvPctEaSxgcuAOurXcyZVYKygNIYF7YTBfOq1eD5sc0uqTK4lKHTIAJjP9xGR
	 o16VhXlvQqjFNbiZyOlctrKJ/B0hln/6jzdIDJkJ3ENKHp+SYflsX6tJ004iOhy8yzGEm
	 GPU/7ABXmKu65XYzrEa0xiOOO3nuD5jJzgvNOzblHif0PGwmffo2MjAQyIlPcKB8Vqivn
	 DoqdXaKIkhcWEgJJ76FSEnH11yDpZuh/9HpIdb5a1hc5XkkvrshY0U+Ju3/nYMC8l++IZ
	 JS6pkZx7/8hXciSzQwRlAhQmHvG36UE8gAZhIlZmZKAdENVtO/Xq5s2dhpjcDT0ma1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434992;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4kdKJoB5JElU+mkT8JkWpCF7sxUHYjMgKynlE0+TtEI=;
	b=R103uQiAHEzNBikwMVDEbs3tUfKmz+pGT1D4tC64ArJ17BAmy7LWG/Qyr5lQhxGpebXj
	 VpGKwxgAMrz2uA+0K3i92DwG669DfTsC4WSgWe5waNc5cfND3w5Z1J7AcDtGZ+3T53HFy
	 ecV4x2cvMV8lNPE5gLqbe757iGlUEskPmxuENEaeETQZ8dzqXRQWcgM1GeQpLXx5GqdEn
	 kZEF+8t0H46dCLRQZNy1BlVaKa4JdOP/58EvyzmZj/Nr/ImEP6k7ggk5hETBGyB9xiAoj
	 4cgtb6HhQmz+oWwHqWT8Urk7XQ811oqSmAnp/5wttVNXqI+yW/o4qbe/h9TGyZZMX8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=G3sfncuZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19CC9606A31D;
	Wed, 16 Dec 2026 15:29:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=G3sfncuZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65F0F1F00936;
	Wed, 16 Dec 2026 15:29:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434991;
	bh=4kdKJoB5JElU+mkT8JkWpCF7sxUHYjMgKynlE0+TtEI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=G3sfncuZgRJbxXJmqJI8lxaAW4DROIdy3fc9RMi5kVPRr+nM/To801jeitVQRABss
	 h3fq15J1H4rfoLbtAHfUMzfXj0Kb6JvhIwmc9piBUUybMsX6moLO4g9f/DZoNtpTCh
	 wylOrlnpEIjCQ6/jnsVGfIAHFedVFjlEiB4lhoqQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>
Subject: [PATCH 7.3 0542/1124] scsi: scsi_ioctl: Require write access for the depopulation commands
Date: Wed, 16 Dec 2026 15:44:43 +0100
Message-ID: <20261216145356.091118116@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
User-Agent: quilt/0.69
X-stable: review
X-Patchwork-Hint: ignore
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Niklas Cassel <cassel@kernel.org>

commit 040d27029306f59a78c3af32f665693590244043 upstream.

scsi_cmd_allowed() lets anybody who can open a SCSI device, even read-only,
send any SERVICE ACTION IN(16) command. Besides READ CAPACITY(16) and the
other read-only service actions, that opcode also carries the storage
element depopulation commands of SBC-4: REMOVE ELEMENT AND TRUNCATE,
RESTORE ELEMENTS AND REBUILD and REMOVE ELEMENT AND MODIFY ZONES. These
change the capacity of the device, and after REMOVE ELEMENT AND TRUNCATE
the data on the device is most likely gone.

SCSI devices that support depopulation execute these commands directly, and
libata translates them to the equivalent ATA commands, so a user with
read-only access to the device node can truncate the device through SG_IO,
SCSI_IOCTL_SEND_COMMAND or bsg.

Treat these service actions like FORMAT UNIT and ERASE, which also destroy
data, and only allow them if the device is opened for writing.  The other
SERVICE ACTION IN(16) service actions remain allowed for everybody who can
open the device.

Cc: stable@vger.kernel.org # 2a0adbb80a2f: scsi: define depopulation capabilities related service actions
Reviewed-by: Damien Le Moal <dlemoal@kernel.org>
Signed-off-by: Niklas Cassel <cassel@kernel.org>
Fixes: db496721cb0d ("ata: libata-scsi: add support for the REMOVE ELEMENT AND TRUNCATE command")
Fixes: 1e307ca61a9c ("ata: libata-scsi: add support for the RESTORE ELEMENTS AND REBUILD command")
Fixes: b448bb42bd10 ("ata: libata-scsi: add support for the REMOVE ELEMENT AND MODIFY ZONES command")
Link: https://patch.msgid.link/20261117122952.3451870-2-cassel@kernel.org
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/scsi/scsi_ioctl.c |   16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

--- a/drivers/scsi/scsi_ioctl.c
+++ b/drivers/scsi/scsi_ioctl.c
@@ -299,7 +299,6 @@ bool scsi_cmd_allowed(unsigned char *cmd
 	case GPCMD_VERIFY_10:
 	case VERIFY_16:
 	case REPORT_LUNS:
-	case SERVICE_ACTION_IN_16:
 	case RECEIVE_DIAGNOSTIC:
 	case MAINTENANCE_IN: /* also GPCMD_SEND_KEY, which is a write command */
 	case GPCMD_READ_BUFFER_CAPACITY:
@@ -329,6 +328,21 @@ bool scsi_cmd_allowed(unsigned char *cmd
 	/* ZBC */
 	case ZBC_IN:
 		return true;
+	/*
+	 * The storage element depopulation commands share the opcode of the
+	 * read-only SERVICE ACTION IN(16) commands, but change the capacity
+	 * of the device and may destroy its data, so treat them as writing
+	 * commands.
+	 */
+	case SERVICE_ACTION_IN_16:
+		switch (cmd[1] & 0x1f) {
+		case SAI_REMOVE_ELEMENT_AND_TRUNCATE:
+		case SAI_RESTORE_ELEMENTS_AND_REBUILD:
+		case SAI_REMOVE_ELEMENT_AND_MODIFY_ZONES:
+			return open_for_write;
+		default:
+			return true;
+		}
 	/* Basic writing commands */
 	case WRITE_6:
 	case WRITE_10:


