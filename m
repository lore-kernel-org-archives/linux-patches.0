Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444037;
	b=i89RslpMW/xkhOESqll5YhMwtOTt+nDWmOVB4FW1Zf9oQBV0wbJkqbaYSM06leWNOqEu
	 whZ52Ois/hu0Dro3pb2HzhtZn02cUbrePM9FeUWHCPlsRXtMRQ8lNr42ou4xtG3dbY9aj
	 LDbtw18YyZqFeUYSecDGQWR8VXTzSYq+8n+PnaiyHHHTNXzfHrOHl+AS9GOrRKXspqtve
	 SPWyJC9KEKmGgxyG8aG4x8b4oqGHxtRoMHe8HStxB1QS0bVB8ZpupdeodoFiR/ybbV7+i
	 4Bg1+9bPQh2BcZSl3QE5ehR2c5m/8xf2S544zFQx0ZTGMuAdCwrAMa1Wqz2cU7Yca0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444037;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VY1X7RTEUlaAsdVjMEpexSUoQKo6JnTQ1RDn1Ebx70I=;
	b=REXwiHrbT0KDjW/TuoyAqCD4hm8fTcRoa/Nf/M+WK15O8fZBudDXkc8gbTIY1I5iVMPR
	 QQB07Gs6LJnbK34bNr354Iq3ZNdK5igYFt3Ljo2JdQYq1bsYXQIg88PZaIH/UfuHexNbO
	 so2rpBjJyq9RhaHqgIhfAY1Bcd/Sqnl2R7zP8ttcb73BQ2PwJt6p1K/vn7tCM/llLo9Bv
	 lSeWdi9uYpNieGM/aV08JtCUr3a8/tTmvtfNXL74sltJF6Uwz4vWJCRVT3vZgWf1ye5Qg
	 Zg0dFzoNsE8E8w0Gb5msPPEaUYT8fwu9n3h0DQfOI5B8ZPhq/RKOTW57q0ItwoXTR8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="pH6/fXsW";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17E8F606A32C;
	Wed, 16 Dec 2026 18:00:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pH6/fXsW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BCA91F00936;
	Wed, 16 Dec 2026 18:00:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444036;
	bh=VY1X7RTEUlaAsdVjMEpexSUoQKo6JnTQ1RDn1Ebx70I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pH6/fXsWxx2e52dpvoJIRs1VTVo8j+o6+dLWu66CAr4JPex3XAvnlY2lm8pUNjE1W
	 E7/GRl2rvkb86j9G+sKEqY3NxwgRl8nXBuGCKTO9AJozDcGUtcHbTnI4q+YXA2C/fK
	 7AgU95bHUUZ6Ryh6kKjpPkRyXrAx2lIOLerCsEW8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	Randy Dunlap <rdunlap@infradead.org>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.6 598/631] watchdog: it87_wdt: remove documentation references to removed module parameters
Date: Wed, 16 Dec 2026 15:52:54 +0100
Message-ID: <20261216145310.137467917@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Ethan Nelson-Moore <enelsonmoore@gmail.com>

commit cee43e19c1a881763a03dc4986f4e0462b645e3c upstream.

Documentation/watchdog/watchdog-parameters.rst documents the parameters
nogameport, nocir, and exclusive for the it87_wdt driver, which were
removed in commit 1d7b80394c48 ("watchdog: it87: Convert to use
watchdog core infrastructure") and commit 893dc8b5c978 ("watchdog:
it87: Drop support for resetting watchdog though CIR and Game port").
Remove these parameters from the documentation.

Fixes: 1d7b80394c48 ("watchdog: it87: Convert to use watchdog core infrastructure")
Fixes: 893dc8b5c978 ("watchdog: it87: Drop support for resetting watchdog though CIR and Game port")
Cc: stable@vger.kernel.org
Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
Acked-by: Randy Dunlap <rdunlap@infradead.org>
Link: https://patch.msgid.link/20261208033612.54289-1-enelsonmoore@gmail.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 Documentation/watchdog/watchdog-parameters.rst |    7 -------
 1 file changed, 7 deletions(-)

--- a/Documentation/watchdog/watchdog-parameters.rst
+++ b/Documentation/watchdog/watchdog-parameters.rst
@@ -275,13 +275,6 @@ it8712f_wdt:
 -------------------------------------------------
 
 it87_wdt:
-    nogameport:
-	Forbid the activation of game port, default=0
-    nocir:
-	Forbid the use of CIR (workaround for some buggy setups); set to 1 if
-system resets despite watchdog daemon running, default=0
-    exclusive:
-	Watchdog exclusive device open, default=1
     timeout:
 	Watchdog timeout in seconds, default=60
     testmode:


