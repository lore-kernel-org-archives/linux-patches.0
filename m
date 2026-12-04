Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382031;
	b=WPL26tO87G+WPWYN9T2tCdc1LBbSKgqRscDyui9+L8AMUPdu2O7pwe0GUahKcsf73t3i
	 S7gecYk4/z3XQdPP9vLTPeVatN/ddALc7ALmt+kpmx/wunQFXNw2G3v7DCe8/4o2oBtnf
	 CGYrcQ+sENt7PidkYJwDpnqtrBJzHUvBY8zw1rb15TUCBYbdEy6ZqMFMbbyErwEHw3zb6
	 bG40o/kpf185LvIicjNB/oQgVag6qgQNNakT3QeV7/F4iuludviq0YpSMQ3roEt1ZWKJf
	 AvFy/gP2lJpT0Xcsij80Em8k09Myxdtrbh/g1Rzpqmq4Hy/UbjJIRdcigIFty8v2Mhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382031;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FGmU/NnA4BwN7GqRfXCvoo0dpFQZiikJN+8V7TZ5rv4=;
	b=NYAxnGxW+pAz9WqniuoNdRuMtCotR9f7cW/5XaiVpnRNxk8SkorK+yZJ7/s6/FJRwwoI
	 t5vTsZ8CE3cWg5XrjU3yZ10P18Kjy0hDeC1JnPUdsAWVWQqSASu+p09gcRUPtRJYJTcX4
	 y7IfvlYm1ZGFlEq2mDw/kWFPvVpRQ+do4ZwRQHvhxOuXxU/hqro2CpKSNIaFz19EZCycl
	 +Bawy0A2mgXaXbscQ5WvOpkd9PxVnH5YjCcV08M0EM45Gv72s8VWv2KON1OH58K0A+CZq
	 63mQmjM+jYrgS8ZjH53FeESqVabcquT6GrTSZ5PBE8CchYUbMa+PFOQrjay8W/ETFFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yApImE38;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 373EE606A32D;
	Fri,  4 Dec 2026 11:00:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yApImE38
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F6A81F00935;
	Fri,  4 Dec 2026 11:00:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382031;
	bh=FGmU/NnA4BwN7GqRfXCvoo0dpFQZiikJN+8V7TZ5rv4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yApImE38VqNbtXjoPMZ+cFfSYX0rh6/7DL/1u3NCJMAtjBoIZjX+8goHVCBUUyo6a
	 XpMMZJGq0fXJD4qnCuGfFN4XHeCIRVyCvSVGAcOfvsbvpUDj0KvDkVwMRScC0sU9/A
	 D9vCABqO9ZnVgsVE6Jp5+8aajxMUrShbD5IGSfUk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhu Jun <zhujun2@cmss.chinamobile.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 237/703] tools: gpio: Return success after monitoring requested events
Date: Fri,  4 Dec 2026 19:02:16 +0900
Message-ID: <20261204100634.116653778@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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
index b70813b0bf8ef..af223e254bc98 100644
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



