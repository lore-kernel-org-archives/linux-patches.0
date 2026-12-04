Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388807;
	b=XAcWGwGPfuEvNjWL5ulnXKbxczmsG7camdWT1HTOYWVFWMCMhN9pbwSgJBFYXdU+cKte
	 SuHcdIuPJwfLtLQWOzdiZqT1AB5cAaYVp/4jaUl3aOnGT2EN3lnpk5/AtiWeSgnqPNIjO
	 NLvFjTG40B692l3KnZVHR5L0HqGWkBw23weIUvjACpyQ4Cd3QrH22cYbynnHSctZYt2kU
	 g6tDEH1BbjoiPXc1il/xpEjSxtE6DyClP9CriWT6kL88P6ZQ0JKARrTec0Y+aS2LKUJM0
	 1H2vyXqkPQz/YFF7x9GJEe84nPpJr7YKmN1wxHjt299phSB2IHStV54xsnEibT16nHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388807;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sU07YkhFErE7DU6PiUhjCFq9snYXh48eqmPaWyluPTI=;
	b=EZdfmw8hUcNuGa+kaMhZaqmCZ0wqfpLjYWZ0CckAA205KmjE0OASXdGNTE1jjrK3jQKP
	 Qr12G+nhcYgiOYhjQDwsWdcvQEt+I8CHCUbvY5iw/T4WZmRoZaZoiR7xLqAKoVTv9xC04
	 J0YQnXHCT91avjAfUUP9dH/QXhcxMslWEa+/H7g867apwVkTTmI/vM+VKxKrdcAoiare2
	 Fk/s4VoE5YOCn0kuHtnzDKSG9LTRI5sY+9Sk2ct0ItnF+OHZFOFG0FVNgBb7cdL4inCta
	 4sJcwznH9xNRhHHvs8AwtKFhszA0wG6/18Jv6ZVy4LK0e4rRbzLZ056z+OopnjYZ2Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RhrG7plx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2119606A32C;
	Fri,  4 Dec 2026 12:53:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RhrG7plx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE6971F0092C;
	Fri,  4 Dec 2026 12:53:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388807;
	bh=sU07YkhFErE7DU6PiUhjCFq9snYXh48eqmPaWyluPTI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RhrG7plxqNUUUfyryEJSe8Y9ZifvkFGspAaRzdizlfdkFecuqSgPYhmrobHf3PRxm
	 503aUMaet6PT2qss0dyTOmhiK5ZaX//uyDMD0LU/V8XobgxQ8K2nVJfiMOmsRhz0Rn
	 JC/J7wY4j8e8h2BgPKXSs1+frKyEIU8+YzERCed0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Anton Lundin <glance@ac2.se>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0719/1059] hwmon: (nct6775) Handle dual use registers
Date: Fri,  4 Dec 2026 19:04:10 +0900
Message-ID: <20261204100702.599773223@linuxfoundation.org>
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
index 7e8e265cc6c18..548837c4113a4 100644
--- a/drivers/hwmon/nct6775-core.c
+++ b/drivers/hwmon/nct6775-core.c
@@ -1151,14 +1151,12 @@ bool nct6775_reg_is_word_sized(struct nct6775_data *data, u16 reg)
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



