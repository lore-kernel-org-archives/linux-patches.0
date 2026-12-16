Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434887;
	b=y0OyY1o/C86Ed77dbjl8PA0IQ3fpcJ4gRt6J2stEDD1UT4ajvSmcghxWImngTtWFobLs
	 oNhLSa+aJ9NY/Sl57mx06enkwQ9UYCFQ4xnQuaTXFR64C87kbsWcFxHJejd6hh3r3TRun
	 HjecI1reDs1zVkqVCHNC0ebMcR0uGThgjf2FXTiJmrSk8hNjo6wsXTTJbVeuDUdzJcaaB
	 H6Pnor1tRcxcTBPuGyE2OKaZEaMSxG1ZpLFflhz39Qq0suAmLIPvFP5ydi8sKfXh0k3Gz
	 KGzgs/I3hHQl1zvxVqH2VNDsyoBCyMeAsEePgO2Dn8mcZQ1dxXg2mOrsCAAHAbIUdUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434887;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tXy3+oOeq+no0C/INNX/x6jNOwCTf2GAfgbsZCpL2Fk=;
	b=D32efMydO+07hPaIw3iDY3YCP5bTPghQh0x08OgtQxo6Mr0lJJXuFfWLvkimhAGELz2D
	 i+ZianYFEGieF3mfGYGD+XxQ7dB4uX3C139/DchgAzAEFT+F9ElDtheOrWScdtSx/iY1C
	 1gOegGvbfBhBPybemMnZmsiUgFM44mt2vFfoPdec21+TfCj52lcZshqhVkKkr4lNNLrJA
	 OkDJZK1EW1OWQuBxk9zWHnYcE0JRCR4GLR0gC9wPREGAw6Lb2KMswVmUMxwBX6LN2am+F
	 1nrZjsKM8yrf4urZCA8sI0+zJg7RJ2Ydz7HUONUqCcBXHFg4bCCG9Yj6GU+8ItoQ83w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wHX1PuWF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DEF0606A32E;
	Wed, 16 Dec 2026 15:28:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wHX1PuWF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2B021F00936;
	Wed, 16 Dec 2026 15:28:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434887;
	bh=tXy3+oOeq+no0C/INNX/x6jNOwCTf2GAfgbsZCpL2Fk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wHX1PuWFlEKIGELrSkr8wyuWMD5qT1yDvws1cQmPKKyWcLwH7/n5zQzmkiQiLh8WH
	 BXxaj9MrbQmoHpZCa5QMyWEQWHUVmCcIRK92bd36ctrY9wmlqXwjqczPxRufzvqkDX
	 YEJ8lh83TUJk6HUKvKnW/BMLHIR3I72YRRafPbgs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhu Ling <zhuling0805@qq.com>,
	Sashiko <sashiko-bot@kernel.org>,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH 7.3 0505/1124] can: netlink: fix CAN XL PWM attribute sizing
Date: Wed, 16 Dec 2026 15:44:06 +0100
Message-ID: <20261216145355.127450409@linuxfoundation.org>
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

From: Zhu Ling <zhuling0805@qq.com>

commit 3949d692d64642d8921e4ad0d0e91ba73a668a4c upstream.

can_pwm_fill_info() emits the PWM capability limits whenever pwm_const is
present, regardless of whether TMS is enabled. In contrast,
can_pwm_get_size() currently returns 0 when TMS is disabled. It
therefore underestimates the required netlink message size by the nested
attribute header and 6 u32 attributes.

Always account for the PWM capability attributes when pwm_const is present,
and account for the 3 runtime PWM values only when TMS is enabled.

Fixes: 46552323fa67 ("can: netlink: add PWM netlink interface")
Cc: stable@vger.kernel.org
Signed-off-by: Zhu Ling <zhuling0805@qq.com>
Link: https://patch.msgid.link/tencent_9A525E0656A4F7D4CA9CFA1AB1A4BFC6D706@qq.com
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-3924d490-baed-49dc-880a-6fd1163cf08d
Reviewed-by: Marc Kleine-Budde <mkl@pengutronix.de>
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/can/dev/netlink.c |   10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

--- a/drivers/net/can/dev/netlink.c
+++ b/drivers/net/can/dev/netlink.c
@@ -783,7 +783,7 @@ static size_t can_pwm_get_size(const str
 {
 	size_t size;
 
-	if (!pwm_const || !pwm_on)
+	if (!pwm_const)
 		return 0;
 
 	size = nla_total_size(0);			/* nest IFLA_CAN_PWM */
@@ -795,9 +795,11 @@ static size_t can_pwm_get_size(const str
 	size += nla_total_size(sizeof(u32));		/* IFLA_CAN_PWM_PWMO_MIN */
 	size += nla_total_size(sizeof(u32));		/* IFLA_CAN_PWM_PWMO_MAX */
 
-	size += nla_total_size(sizeof(u32));		/* IFLA_CAN_PWM_PWMS */
-	size += nla_total_size(sizeof(u32));		/* IFLA_CAN_PWM_PWML */
-	size += nla_total_size(sizeof(u32));		/* IFLA_CAN_PWM_PWMO */
+	if (pwm_on) {
+		size += nla_total_size(sizeof(u32));	/* IFLA_CAN_PWM_PWMS */
+		size += nla_total_size(sizeof(u32));	/* IFLA_CAN_PWM_PWML */
+		size += nla_total_size(sizeof(u32));	/* IFLA_CAN_PWM_PWMO */
+	}
 
 	return size;
 }


