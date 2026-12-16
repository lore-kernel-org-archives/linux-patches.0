Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436170;
	b=PyO//PilIUfhG+Njq80xdRVlO6M7H+fqYxTH3gNqKwxyvCcqrcJbmHRtx1nn3p9lZOWy
	 crcvA99J08p1yhAuy5pV7f/MHK2wiNOL4L6V5D6qLIfGjedcQ+Kb0AyPPWQWKamCpaut0
	 Am1gP3YzkLhYDILy00scsxw4ReblXLqJIIho9MjexocB3XEtAJnbWPxZL2yrUzk6EDPv0
	 fz+brRK+wk6OWmHaLJC31FZAYtvJCuJ3WX6TwNPlOUQxDuGbrEGbhdXOHL/yXAJPYsCki
	 r3xLhLtqbcDl279U7w4bY+L3dsmBxt9BzZVz+xcmIeoHx7eF94NhX36xIGE0jiAFTcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436170;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kChF6v7hCOjICMfJFzATkzrL3ig0ovANN3njfZzIJbE=;
	b=T0+z9+p6p3AcB39iQP4ni58ewNZyi2KrkudYjxUhJ5dTBfQfOIN1MZo9cEU6HZipROMO
	 t3gQoPR3ZsSDQVcMXH8NurVbxbJgb3il9YBZszlqc76wLSaHygVUXuOn7qXhoXRV7NQXn
	 bBX01tNA1oRZUYkpnPshSb37D+MHIXdoq9v+enap33EQ852FbSV9BeB4kO6MLNRLdzKom
	 Htqcol2JBMkIDD4aYyt9VZ8Q0Oav7pXE6K8pOU8J/WGem4uNgwV6m2sG2/htIFc/viEkM
	 4AlvdEqQ7SrD9KGt9emJn7E/fUSRX/hQYFxOh++I6X0biDCmgax76dWBN/52qZkdchA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=H2m69Jcg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6EA9606A329;
	Wed, 16 Dec 2026 15:49:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=H2m69Jcg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 286421F00936;
	Wed, 16 Dec 2026 15:49:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436170;
	bh=kChF6v7hCOjICMfJFzATkzrL3ig0ovANN3njfZzIJbE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=H2m69JcglKeF3BM/MCh42XIj9OQLZm6AJJseB19bF3Jizgz+RwKqt5n9QPsif4BZu
	 MNQCUriW4VQLdOQAJG6d1LlTSL9SzPNfCiZV4mZ9M1ZNqaoXadJzebePsk1lCyu1bF
	 wSyU3hNzx3s61un6IdKp4MVbZy2LY/E/fJKTc+Q4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	Randy Dunlap <rdunlap@infradead.org>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 7.3 0960/1124] watchdog: it87_wdt: remove documentation references to removed module parameters
Date: Wed, 16 Dec 2026 15:51:41 +0100
Message-ID: <20261216145406.864943038@linuxfoundation.org>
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
@@ -267,13 +267,6 @@ it8712f_wdt:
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


