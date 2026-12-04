Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383483;
	b=vdMyqovNwy0V8/nw0EaLP3Dh0CRdYrVSh8kgxnzFX7TiWLvWBWWKozt/SNfMCVFRMIKf
	 xSxwM7/nyYkiiKl9f5K1Pt6XN3IBOXo2ufd7fZrwxqRs9bTsFuZJP3u2OJcL4LCGYWphb
	 lOP+1u6wTvME8QF4m2UOfu+ZfIw4YTHmncKlEag1+TtfN3yzUYSyWSBabBbUQYNfz4S47
	 e8bgYfTF/ohNgXSK2aCFZxK2wC75HiMq2DutTFby6xzaBkNw4N6HT/EwyIhHVfoyRyFDE
	 ExNmSvERCXVi7x9vn/7xLlUIM+9UfSCLrWojnAfCmhqG192EmRfDDC5HOex1TQVHqSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383483;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XQSDYKYXmakwmy6xK4JGW8U63oh5qor5iEoqI/Uk80E=;
	b=Eym4VtFJliOYJF9d1S4755oqyHPZJgafTnLPWya3H1xxaPl4jI2PyjMxqZlDpIrjDXRv
	 RO2YdHb5AuKGjHTdrIOLwwS1Ofwn7jqzsjuh6Ku84iwFKGQdm1HgJ/uUZ36DhAefGtY+o
	 YxB562z4kaWNzUmZC3sovdm+D4JEyaJMkOSgeZgo6+UaOx0V+u88yyp/92YMJYTumN7sb
	 t5XnOWxhuGKs0BfqlzaasPN3Lj1BDbxJVR8F1gzRRtdO2pT9rU3X5zau0tTKw84E8f7QX
	 FLk/wFS9qVkMay7T8JqtvpCAVWuqTOA1DUvUpXeqV5J30+g6ixMXLiFuxmW00JJiEYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=b0Toh5pU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F4F0606A32D;
	Fri,  4 Dec 2026 11:24:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=b0Toh5pU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFE601F000C2;
	Fri,  4 Dec 2026 11:24:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383483;
	bh=XQSDYKYXmakwmy6xK4JGW8U63oh5qor5iEoqI/Uk80E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=b0Toh5pUx1XZei6XWxH06EMeahpUJPCNpVZR+TuW3WOY/XIqOOdV9UDlkpy6Q19sV
	 EgQHQ4h5FsLALP/Whl6GgECXz7vHZBK5rlJ4osXZqYVYslwkqnYr3JdHW7LuUWUdZI
	 LwjpFS4y5Fg7iVeSBmmWr5VVWfex1Cd6TRDoW4MQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhu Jun <zhujun2@cmss.chinamobile.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 243/555] tools: gpio: Return success after monitoring requested events
Date: Fri,  4 Dec 2026 19:04:46 +0900
Message-ID: <20261204100618.443249201@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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



