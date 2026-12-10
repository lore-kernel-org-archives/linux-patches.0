Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916612;
	b=lCl/DUttBX9prG99mSUWJERXWfsWd4OZnpq90NGpG1ilpJg8cMTIOvBUAje8Se071lq/
	 ks6JWRZ9YobTpvxaMriKHUP50SsFCatExX7vT5LOrkiScOQ6IJt/SJcMrRxToVfJxbNs4
	 PMuLLkCeTP7vTxz6mXtGcLBUdz5rjJHN8WuqYnTEjvfeJCZpRB7IV3anwZI7fOrukUj5I
	 VIC6xlKuzOl3zINcPbYwSCluOqerivyYDIDe9+kH1gKhT+2MJtADVv+1352AlWcK3eYDE
	 LG71ypGQVa/iqP/4qdNgfDr2shKZ6WWgwoMKpk1S6QaUPPhOmBP3Q1hjWUZxqyojuvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916612;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NWl7zjCffdd8oASoxNTb+Uuvs7O+j0iZqo8hqphKy2U=;
	b=pflndGpdzU4Kf9h03qID7eGVmiQ8BAyNKx68SjAKHqvpPOrMTfSFiOPE3FY7S3vyP0ly
	 nLInpy+2hxhldpiMbz3bdNs5TzVBq1siShDiB7xxnXALNKV5maA5hxeiME5jnhIPkUcFk
	 Lc7QH5tz4vj4rhtXv9wYJNIfhRosoYbWLIH2Q+ddaCz7ZbHUFM2Aiw06CZammnsgLfB+9
	 FYh9J00OnwJcnt7sevNIi1MfUjIvuY7dqyaZSe4672IC3DLznVSBCfcTDwZ+Vf26tClQz
	 uf0BCfQgFvYJTo1bbki4paNEWmkVC0QEsu3+O/CCA+TqZgNDPLbq/De/DiafsQwj09A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UPTWkP7k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E67B1606A31D;
	Thu, 10 Dec 2026 15:30:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UPTWkP7k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE49F1F00A22;
	Thu, 10 Dec 2026 15:30:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916611;
	bh=NWl7zjCffdd8oASoxNTb+Uuvs7O+j0iZqo8hqphKy2U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UPTWkP7kOjxvXsKlO5PBq2BVIi6sepYLq/0dTY+PITTtXaFZdeT+Cre3dlWs71TZo
	 zKY1/LtRH9rV9a06jlXrOn7cC/foy7RDhv1XduRbVWNoZz34AWLdbWSp3lqjnxCFQN
	 +j0PI0FAS2IBEZjYx2UOnUFD+KnM7KVx0hdvP5FA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sergei Kuznetsov <kernel@phnx47.net>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 399/502] Input: xpad - add GameSir G7 Pro support
Date: Thu, 10 Dec 2026 14:39:07 +0100
Message-ID: <20261210134033.730166139@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

From: Sergei Kuznetsov <kernel@phnx47.net>

[ Upstream commit d1eb0afa9140c740ff29985f9b89b1926b1b502d ]

Add the GameSir G7 Pro (0x3537:0x109c) in Xbox mode, connected through
its 2.4G dongle. The controller uses the GIP protocol and was already
bound through the GameSir vendor match, but showed up as "Generic X-Box
pad" and its Share button was not reported.

Set MAP_SHARE_BUTTON so the Share button is reported as KEY_RECORD.

Signed-off-by: Sergei Kuznetsov <kernel@phnx47.net>
Link: https://patch.msgid.link/20261023121314.8024-1-kernel@phnx47.net
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
[ sashal: Adjusted the trailing context because the CRKD SG and ByoWave Proteus entries were absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/input/joystick/xpad.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/input/joystick/xpad.c b/drivers/input/joystick/xpad.c
index 88ac7158fe5b1..1f0fa308051f1 100644
--- a/drivers/input/joystick/xpad.c
+++ b/drivers/input/joystick/xpad.c
@@ -433,6 +433,7 @@ static const struct xpad_device {
 	{ 0x3537, 0x100f, "GameSir Nova 2 Lite", 0, XTYPE_XBOX360 },
 	{ 0x3537, 0x1010, "GameSir G7 SE", 0, XTYPE_XBOXONE },
 	{ 0x3537, 0x1040, "GameSir Nova Lite", 0, XTYPE_XBOX360 },
+	{ 0x3537, 0x109c, "GameSir G7 Pro", MAP_SHARE_BUTTON, XTYPE_XBOXONE },
 	{ 0x3767, 0x0101, "Fanatec Speedster 3 Forceshock Wheel", 0, XTYPE_XBOX },
 	{ 0x413d, 0x2104, "Black Shark Green Ghost Gamepad", 0, XTYPE_XBOX360 },
 	{ 0xffff, 0xffff, "Chinese-made Xbox Controller", 0, XTYPE_XBOX },
-- 
2.53.0



