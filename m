Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869598;
	b=2+tKsWlSd9skH58aP/aJN5HPE+RDvlidjbG9EBjzdSQdMcA6keSlfwclWS/LsTQqSh4Y
	 VbMLoIU3RcIBulUCLQQCWKn6RDXOxPMjTzHcx1DWvxtFNYxun7S7pEh7IFI/w+n/5hZsK
	 h7+q29ZWE6jRb3fZq1Fibz+vp2KTsyP0XwshkgnMGD+TQmPWRysO7QxTuQseqDurExe7v
	 CWXx+cTKR4fMNdVkvX5XVVPfJVFxaBk9PscIB28YRCpKk6q8DHr1nv/QC6s2p7hstb8+K
	 ijpg4CkHLAKe3CZCXWEdw4wVlxC2lzDxMzQ0OTyxLQ2Yojs9jtpNnuaSyOql5+e4L9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869598;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TlsTcWOm44qsaqLTdb2ISQunfgRi3eo4ZpCH+aP2VLU=;
	b=fq9ZzWfDM9xVKHplNsYXKks+rCjJdLfg08jC7N5OqphTbhJiF8qF3arglL9jJdsJHhoZ
	 gQ0f5kjDQJQAN3B3pZ7dAirZFcWdev89VtLnGW/4WywEHkrCxZwmJKfd2rQ89LTI0JkZh
	 ysfyezm67/+0f9SmYwb/RGlhUQi6+/Yg0YwT0y4CQwysKmUckWv7flJaS9aOlZfgTE+TF
	 J4e/W2WWl4qdTz/7EN42bxv2DA1I85RprTUnWqBhN3R+FgfrJPgc+EW10QZk/wFWkgP1K
	 OfY2nQ/H2DP8OgbpPqmz9nctApwOJ8y9BIXWe57iV1Hvf4vBDnC4fkgHustVYMq33Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="igsG/lg4";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 385E7606A333;
	Mon, 21 Dec 2026 16:13:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=igsG/lg4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B1171F000D9;
	Mon, 21 Dec 2026 16:13:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869598;
	bh=TlsTcWOm44qsaqLTdb2ISQunfgRi3eo4ZpCH+aP2VLU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=igsG/lg4/PiXVzf/BMwI3fps1Y8avzsI3d8UCYpnaR81SJZfJ2WcNKVbRhCuj/ZcD
	 H4ndkwPWiW8wpw9Afk5vvPFFGnWn4ntTGRDteiD3lwvt8UFNJQ7uB1877Mp8dr4YOe
	 IAXHK9+hcizdDoSKEHgCEeVzcRErmzQa1PYwaJH4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 100/336] Input: stinger - zero-initialise driver state in stinger_connect()
Date: Mon, 21 Dec 2026 16:50:41 +0100
Message-ID: <20261221155105.658268863@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Lee Jones <lee@kernel.org>

[ Upstream commit 5c49f10c44a50c6dca6ba28ca1141e85525ea1f9 ]

stinger_connect() allocates struct stinger with kmalloc_obj() without
initialising the signed packet index stinger->idx.

When serial bytes arrive in stinger_interrupt(), negative values of
stinger->idx pass the stinger->idx < STINGER_MAX_LENGTH check and cause
stinger->data[stinger->idx++] to write before the start of stinger->data
on the heap, corrupting stinger->dev or adjacent slab memory.  Initial
values of 4 or greater never match the stinger->idx == 4 reset check and
permanently wedge packet assembly.

Allocate struct stinger with kzalloc_obj() so stinger->idx and the
packet buffer start zeroed.

Fixes: 17dd3f0f7aa7 ("[PATCH] drivers/input/joystick: convert to dynamic input_dev allocation")
Closes: https://sashiko.dev/#/bug/linux-bad333c0-5b62-4ca5-ad93-204400bcba3a
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
Link: https://patch.msgid.link/20261123183200.3900004-6-lee@kernel.org
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
[ sashal: Adjusted the patch context to match kmalloc(sizeof(*stinger), GFP_KERNEL) instead of kmalloc_obj(*stinger). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/input/joystick/stinger.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/input/joystick/stinger.c b/drivers/input/joystick/stinger.c
index 1b24ea21aa304..021216f811c0a 100644
--- a/drivers/input/joystick/stinger.c
+++ b/drivers/input/joystick/stinger.c
@@ -118,7 +118,7 @@ static int stinger_connect(struct serio *serio, struct serio_driver *drv)
 	struct input_dev *input_dev;
 	int err = -ENOMEM;
 
-	stinger = kmalloc(sizeof(*stinger), GFP_KERNEL);
+	stinger = kzalloc_obj(*stinger);
 	input_dev = input_allocate_device();
 	if (!stinger || !input_dev)
 		goto fail1;
-- 
2.53.0



