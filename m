Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442223;
	b=HMjjjjkvmqqXMghIo8ErCAgxcUe76cV8IW/U/JtB/McjleCMNbbgSKmITxLS+M642igB
	 CQc8nAHewa5e7Q508ex+AU544pZn29MNRa7Jgpt8hd+sZJZPx9YwTK7zTfpdP9uF01W51
	 bbL1xisORxhqORBqUtHGyfOtg3+b1dSS3YNuz5rOqhagvDOQ7UT2oXzWaWM7hEJsZV4Gm
	 Rjc98q1uLmWNv3VOIFeJgfUkjU/rnnN/0dsg35thFfFMiF4/L2PXN61Qi+PzEqrQGEq1d
	 0jLI8Qz9cnc3xFh4PAYhvYQaPUpGpNrYjs6j6398o6nNjjXxGx8KTXgcQAY/wGfKe1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442223;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SQrDOIDnvrlkfoJBkOfd03NLWVMzzlu+9pyoTTl+La4=;
	b=vW3rKfQLQjWfX3lIxP/IwIdJ3uOT8CjKaaYOCaFSGu06WzMMzAXlg5Kid5ElGu2OPxpJ
	 Z6A3QN7KyYGJRyoD9VRBod9L6n9CK6FUWUvhlsUlz8/iRFZ5hQKIWUZubyHqFYwCn4uBI
	 Y5kTWmnLZCbs45y+N+ya/aQH25IbXgOubDbwV6tgXWjohXgCsTSPjwDL49HwUPHwTchaU
	 DlH6JwIxejLM3novLu/6TJbMSt5BLLMQJLiyTaO9cLKIC8JzS7GHvFYLtmioVNcvs1fmH
	 lq90dKkkNhW903D4KyuENU8Gw+6lq53sz3Ck4cbotEhv+1hOzdRy4XKgFhek0nT/4/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vUxHFtdY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9D8D606A31D;
	Wed, 16 Dec 2026 17:30:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vUxHFtdY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C04B91F00936;
	Wed, 16 Dec 2026 17:30:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442223;
	bh=SQrDOIDnvrlkfoJBkOfd03NLWVMzzlu+9pyoTTl+La4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vUxHFtdYXIDpCEbXeGxl/5sDQfwcDYJicV59pC7ctVdunxE7nV4eIhido6xFrg9fl
	 6/m+0jKYAuRTFbMO4tMntyiw0QQT9TFvPOK/xBGtp5u4wk2Vd4lE1vv+TsQV/RiwY4
	 OGRPQyE5wElfnxztPcH+y/EsycI5eoX7NdRIbuGk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	Randy Dunlap <rdunlap@infradead.org>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.12 703/747] watchdog: it87_wdt: remove documentation references to removed module parameters
Date: Wed, 16 Dec 2026 15:52:53 +0100
Message-ID: <20261216145324.221466967@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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


