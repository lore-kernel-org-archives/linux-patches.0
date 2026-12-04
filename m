Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379804;
	b=Qp4utTGqQNNOXo02kCw/pmpMwMkNw8iOsAf+2s0Quru0UC7Mzn3cGZtpo3lv5zvw8awi
	 YUP3M+3qLwr1FFo74FP3rRJxqqePqd91hHLnaV4/Gw+TEy1r6hbAW9BqiwYaxswKr0fDW
	 khXecy/vsTWUvo+O9sGNEtcM4eM73v0yz4PxNqEg6LSBBzVH9jMKF+qB+RoMB1PdAaga4
	 xZpgHJ4plY6z/qK6f8KlCqObHTmoqT2vIUByUt7/V5/liF02XyUHf8IizdX+PHAmPKQOS
	 dXde9OcCN4N/BAOl04dWZbXSQv4R5X7KOKtiSci9/kvSSNNGuhrTKNEUC5Yxl3jppuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379804;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=p4wLVp9P1IS4u8kNVRyIkoh24A9+fi1v/l6BOVHuMt4=;
	b=T0zC8nIbzHFQyfvZ/X4zq7RtnYef7jBdzwIMKpOtwKbCYXK58OUrpOJa3e6G28LlpltP
	 Awx5JJZJLTA3iqlTPQPzpf7e0gbU4GUgN1Ij+XHOMV5PB0Y3WSN1nkSAx+/XonS8hB7g6
	 2/If9XBttwCS3LNheXvpEMTfOwXyL9ekDqjaSzZ4QxtDM7RwxnHN3rvZw1YMmq+suUWX2
	 0fao5Nwts/TCMsHqsN8t/MaOeg6XVupSj4L7QjaybPnWUzk0/cNnIonzYfk6sWoarF0fX
	 RIy1IZ5saVQJ1q5gpqbdk8o+FjPBSSYJnKsk9UrRSyfyq5yKybp/ghU9RFAo0ClUMZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="u7BLfnT/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2412606A322;
	Fri,  4 Dec 2026 10:23:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=u7BLfnT/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45BA61F00897;
	Fri,  4 Dec 2026 10:23:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379804;
	bh=p4wLVp9P1IS4u8kNVRyIkoh24A9+fi1v/l6BOVHuMt4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=u7BLfnT/BVDOUiZ4n/rTsGaGH/6SWwsxQp/HIlEqDkdqnYpwQRws6PDI253wCNhcD
	 zKfpqwzoYP94AQAnO/+7yXAm3O5ZNcggYCbjTkAZnrfk3TFe9ZPiI8+58D5sdU523P
	 7kkckqiTzZFxZ+Q8exqBLERtnsu0MeUGBVDEg7DA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Anton Lundin <glance@ac2.se>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 067/555] hwmon: (nct6775) Handle dual use registers
Date: Fri,  4 Dec 2026 19:01:50 +0900
Message-ID: <20261204100609.805710997@linuxfoundation.org>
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

From: Anton Lundin <glance@ac2.se>

[ Upstream commit ca1abdd1a9b9ce51713a18c8905bf10579533c3b ]

The REG_TARGET register has different meaning, depending on if pwm is in
thermal_cruise or speed_cruise.

This means we can't assume it's always word sized, so we need to handle
it differently depending on which mode we're in.

The code already does this, but the register was configured as word
sized for the speed_cruise mode, which would do the wrong thing in
thermal_cruise mode.

Fixes: 6c009501ff20 ("hwmon: (nct6775) Add support for NCT6102D/6106D")
Fixes: 29c7cb485b32 ("hwmon: (nct6775) Integrate new model nct6116")
Fixes: 437b3c2a4bdc ("hwmon: (nct6775) Add support for NCT6126D")
Cc: stable@vger.kernel.org
Signed-off-by: Anton Lundin <glance@ac2.se>
Link: https://patch.msgid.link/20261109082511.851377-2-glance@ac2.se
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/hwmon/nct6775-core.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/hwmon/nct6775-core.c b/drivers/hwmon/nct6775-core.c
index ce2cf1f229004..ed17b00433109 100644
--- a/drivers/hwmon/nct6775-core.c
+++ b/drivers/hwmon/nct6775-core.c
@@ -1152,14 +1152,12 @@ bool nct6775_reg_is_word_sized(struct nct6775_data *data, u16 reg)
 	case nct6106:
 		return reg == 0x20 || reg == 0x22 || reg == 0x24 ||
 		  (reg >= 0x59 && reg < 0x69 && (reg & 1)) ||
-		  reg == 0xe0 || reg == 0xe2 || reg == 0xe4 ||
-		  reg == 0x111 || reg == 0x121 || reg == 0x131;
+		  reg == 0xe0 || reg == 0xe2 || reg == 0xe4;
 	case nct6116:
 		return reg == 0x20 || reg == 0x22 || reg == 0x24 ||
 		  reg == 0x26 || reg == 0x28 || reg == 0x59 || reg == 0x5b ||
 		  reg == 0xe0 || reg == 0xe2 || reg == 0xe4 || reg == 0xe6 ||
-		  reg == 0xe8 || reg == 0x111 || reg == 0x121 || reg == 0x131 ||
-		  reg == 0x191 || reg == 0x1a1;
+		  reg == 0xe8;
 	case nct6775:
 		return (((reg & 0xff00) == 0x100 ||
 		    (reg & 0xff00) == 0x200) &&
-- 
2.53.0



