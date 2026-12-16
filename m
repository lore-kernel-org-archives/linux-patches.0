Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439764;
	b=tRFrb53MXLrAYZqchzvIUvPHyA+QClTWZwUnJUsn/9k2+2rAbyI1TE3DqzcAsiW1K1Sa
	 yhjgM5WcNMpJsbx0IgPfOO7XT+z9sGTplj8MAAqXz+PGz9L5dv2dz4ZZCCPQiyiDGDSyQ
	 gqbPvdub9H/6IrfkOVqVWS3kFG5l4GKvcE114mYTi5ar95INHsj50b0bSwROqI1U4lVn/
	 k2zC6SkRfuvJkpFpcqTFqeTtnoDqA8vKLZwT7qKmkl0sIzwpy/Y1pGefnTgUpIsnuny0Z
	 sWX9B5nxw3nOa6opbZtZPL2gxxgv0nop5k4FdyRScZGxf8FVsLH3Mo2/SGe9/D3hgbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439764;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t37AwG9i2WRUt2vlKrx5Xm3iSWmlUAA+RvXNQH/ggUs=;
	b=PlPsTevrxyeferEmcGHdh+1yPjwt3La9nsxJuGw491I9G8abTMsg7G/f7mMF3G4eopxZ
	 1dBiPuNeJbIy4i5/SFHWLqf3/kh92ozKGoBLPoXY+RF2EoO7itn3d+MHE1XxnOBl+YMzZ
	 p6n4Ws1b/eaK6s5uJeeYISeHwz6jPSYlPgtAr3XdUiXScExBEjTyBYKxp+vevxZsk6z0t
	 PZ3AaAnwaRwV4QgXkbraCnJGfu8ttd7+jruM80BlQtkBYaWHY2YpL2G0HuQmDNWLSpD1B
	 nHYtI54DCTJNemnks2uILBL3Jz6ZRnSKRWrnGlMM0iH7ZO6Z9rDaXUBWgyQDo62EhOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="jecq/U3k";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46F8A606A31D;
	Wed, 16 Dec 2026 16:49:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jecq/U3k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 990E21F01565;
	Wed, 16 Dec 2026 16:49:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439764;
	bh=t37AwG9i2WRUt2vlKrx5Xm3iSWmlUAA+RvXNQH/ggUs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jecq/U3kW4wghlre7dWVsoaqQTIyeYbBZnWvD2ZRBPdyPByM5VflVOGZULRREGZjO
	 bJwJF5GukD/eUx50s34d3r4aNgJG4bwQ97YWU/yJ+SatfzJpPR3q7c25M2Lw+jB2xs
	 k2czw41Mj5C8dZg4KDhJkyH9j+rUCkUJkhfWRhLY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	Randy Dunlap <rdunlap@infradead.org>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.18 814/986] watchdog: it87_wdt: remove documentation references to removed module parameters
Date: Wed, 16 Dec 2026 15:51:13 +0100
Message-ID: <20261216145348.432942246@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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
@@ -265,13 +265,6 @@ it8712f_wdt:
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


