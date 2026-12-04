Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389175;
	b=hu1HtiC+7utndKYe6/jimiRlnUUieLaJ7M6qXhfAeu+LvMXz0pZMrR30ETU7H9RF1r3G
	 zB6JdrU/WJzxSyfa+mmDtGw70GPtPkcS5RWGODNjqNI4u1FimNiCpZiCe907wDBo5EMsa
	 TNxvjQSrgqkYnNkPx2dk90dwnq29jWahv15YBD76Q54jsElS+/dS3DOxTJyGFnCJnBvME
	 7XE0CXv+9YcVKlKUaJkoy22r4jufadjn814InXYRlFGGJe57M4C8vqsjNen4XU9QocIxP
	 Ub7TBVtEFMAztHqrcxvoWbVy3zuqrXTuCLifntnXzbGFvjBljQpzHnbMn2JfE+lcW8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389175;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+MDagkrhAR02nn4KpKAzzU2Rtvaf8Yc85HPOuf9QbFg=;
	b=El9rKxIBwtE5dU/zWzZAjbZE0gUWh4r9ohutX9yOSt/7yOKYEn1PCEibXzS+DD7JXkGS
	 LNd8Suro0xSICWDOz6bp1Y4Usyog/0vGMsi7kQfFnrJ3DjApbI+Xvbo02v0Nj4lHN0ZEC
	 1xKxURNBINjZ51DGdEhOOQ4U4DE28gxYWKcrujzTcxKZyeoP5yQBw5eJ90npS/6qh6zFu
	 15cZqng3BGIo44sM/RSqo98tyjQMlNMBwlZ1l9AuHIEPPIraHX03sjaNQv97ag7Bsn5TA
	 nfwZJ/4nsSxJJBhCgbFHV6g7JkoK7HSr8zUeX2YCW63rD/US7ZrOE31kwe3zplQGkJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NlUmEUya;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98106606A322;
	Fri,  4 Dec 2026 12:59:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NlUmEUya
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A128A1F00897;
	Fri,  4 Dec 2026 12:59:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389175;
	bh=+MDagkrhAR02nn4KpKAzzU2Rtvaf8Yc85HPOuf9QbFg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NlUmEUyaxNXD1j3YbxIw9s4/DF8W19d6XLaZctnWhlguBFmDmQFzN9oxsvRtdlaG0
	 oEK8l4w6AC2uvJ1LGwnJSorbubkHSguVTE8H7BPUZWHK7mE6hCFWLOluWfQFuiqaK0
	 AoUA6gOr0yoXxeAu0y6YSgS7dPULhe9rxn8kbNHA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhu Jun <zhujun2@cmss.chinamobile.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0851/1059] tools: gpio: Return success after monitoring requested events
Date: Fri,  4 Dec 2026 19:06:22 +0900
Message-ID: <20261204100706.070950538@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Zhu Jun <zhujun2@cmss.chinamobile.com>

[ Upstream commit 1eaf27d99938dd30ea7855174b65e37a2503a349 ]

After reading the requested number of events, monitor_device() returns
the positive byte count left in ret by read(). main() passes this value
through as the exit status, so a successful invocation with -c reports
failure.

Clear ret when the event limit is reached, keeping read failures on their
existing error paths.

Fixes: 97f69747d8b1 ("tools/gpio: add the gpio-event-mon tool")
Signed-off-by: Zhu Jun <zhujun2@cmss.chinamobile.com>
Link: https://patch.msgid.link/20261120062107.98391-1-zhujun2@cmss.chinamobile.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 tools/gpio/gpio-event-mon.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/tools/gpio/gpio-event-mon.c b/tools/gpio/gpio-event-mon.c
index 5dee2b98ab604..77807be4fc39b 100644
--- a/tools/gpio/gpio-event-mon.c
+++ b/tools/gpio/gpio-event-mon.c
@@ -124,8 +124,10 @@ int monitor_device(const char *device_name,
 		fprintf(stdout, "\n");
 
 		i++;
-		if (i == loops)
+		if (i == loops) {
+			ret = 0;
 			break;
+		}
 	}
 
 exit_line_close:
-- 
2.53.0



