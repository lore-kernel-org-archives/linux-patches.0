Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445615;
	b=d/o4G74cdcPeMOAk0iuZ6/AQbNp+lCVYwtQFIgXcMShYXxygIDpG9kJTJb6wHj+s2xgI
	 Jh4NgN9tfR5KLPq/AjIwMzAPtbR+KPS6CcCzcK3AFzRX0WxtOjIBfCwdvYqTT7FR12qse
	 Q1N8pA40UUkbPavSyiT+Wg1wvfkqEmy7rI1Nw0Fl/mnDglAyTYU/rZ/DMdfeBvt6x46zv
	 jTS6BIkYA/nfHRPMdcUlm657i49qJ9UkUIm6seeb/QNkXDArhTcJO8FZLbgtvClPVOiXl
	 EjW8I+1iFP77ApHGgmSz6px1LyyH3ve+sax+6XKR83FO3yRer8kGwMcfLStsVrI6JHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445615;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ayGSx4nITg5JcO83d54TxZsTB7NovpTYv4IaBRzlANA=;
	b=EYTfDirgax26KfJzfMTKsm8IC5QPqikMcUPByVAXNrD5OfhS4WjytBXdPjsJT0oyzLiN
	 9EsVnSGaCWqLPDCWbRWoNpUPt8iQ8XXDVT8aguB7bo829359jgTc2upo3qoGEtpUAELUL
	 mbKuJbPnzhoLADvRR9Uv0Gim3aQc1xu5WmXX0DhqlZd1N3/HOQYn8cqnRJH+93QL/YbDU
	 /O4hGaKxhvgVOwiMyblMAkMw0S3xgZVCWbdT+9THb9jAfo7BfaoYFKvyocj/SvVybzyRH
	 izdHzQjzeDKbVB/CUsOX0MKqo+cGFI+1ZYoQEEt6u1yzcShDfcEorYoTZ66bfIXuAbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VGzGBYDk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D03E606A31D;
	Wed, 16 Dec 2026 18:26:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VGzGBYDk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4AFC41F00936;
	Wed, 16 Dec 2026 18:26:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445614;
	bh=ayGSx4nITg5JcO83d54TxZsTB7NovpTYv4IaBRzlANA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VGzGBYDkQwnqn6jbwD80QL8CvhXMwvOjkfMnsrCds8Kon/Uoo5ncXQ8udd9QyAu/b
	 hWGIukOXDPVq/Qne1fVqYn18DJj1qGh308UqqqAq4GxwdkpLn2n0j8KQ+tEXNWSHqs
	 2zLNCe3jtA6TuERUaYOiYBDwv93MVxmWqSx4SCig=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	Randy Dunlap <rdunlap@infradead.org>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.1 522/540] watchdog: it87_wdt: remove documentation references to removed module parameters
Date: Wed, 16 Dec 2026 15:52:59 +0100
Message-ID: <20261216145300.609907360@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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


