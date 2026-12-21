Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868569;
	b=Q/XflbW9j1Uab9GcVYfRwVi/oDwZqiyvmnFGs+A1fMduxe2uUVEOJh3M1xhCq1yAlGSl
	 PBXjq6CdgLAJU4knvCHCl5icG6QFH281p6FOH7787lOBVc780sExdeOtRgslicHI3epvn
	 Sbutu27byNfjH5DTXkljFcIjMUR1tvAdeys1GL7mvEkJ7c14gzIGf1uFwTC11V2IwILFz
	 wymFHrmgxCZviHokg6RDR6qvaD19X8PpBc7IdWhCEYarv63Xx4pVpWEfu7/bziESqjrcQ
	 q4aXDmNsChYI/KI7l55aHuxW/4Ca8Agv3t8mS61ggL0yel86HlvV04ogbcMJpi9BDOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868569;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BHFDSRD0rK3nw+EC1NoHKTQBEeUzEZxVoRZiTWBAMRo=;
	b=xJsn62J+m1PApEVG/MUBd0ZCTEL3vDMjhv5HLnOhuznk1H2Of7uncBNKeUaYxjQa11u5
	 pIcJrefs6YVx62nf+kIXy8z+c0Tuwz+KYGLvWa9yn2dSRwMDu6LsoxIe3z+OVwCwFWHns
	 cJ3SofgJRDL0KfoP+vHaMHj4QJro2YDB/QCRMlXXPQGZwOW8ZOLgz3R7YjQf7ZCpvGJXT
	 RbPQSDJJLTs1Uf2WPS+uDiupbQAlcuEbO1SZyW4nCUBJs9QcxLhtn6ESQi42UZMbrcSfE
	 dKxOAH/kC6Vd3Li6MZitjqJ3Vw9DwF53ZgHy6/K2n9Zo1UlKVWGTJovoWucPNxmeT/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="BI5Dss/7";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13218606A338;
	Mon, 21 Dec 2026 15:56:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BI5Dss/7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75A9C1F000D9;
	Mon, 21 Dec 2026 15:56:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868568;
	bh=BHFDSRD0rK3nw+EC1NoHKTQBEeUzEZxVoRZiTWBAMRo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BI5Dss/7SHzSUB1zSn7e12brIM6Dg/tBulp11enBIuTi/1N6gyRUroKVcaNZ6mnC5
	 6T0PAs1IhwYgQ1QxgJEa0sq13Ao0BVjrxXX/AdAZzKQ16N5gaG2l4nBJwv8r+8VhEr
	 bubmgMC8JtL+oPEQx6dqwFB9xvNybNBCfS0feG6U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ayush Kumar <ayushkumar2.0ds@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 7.3 049/359] hwmon: (lm93) fix out-of-bounds read of lm93_interval_map
Date: Mon, 21 Dec 2026 16:49:09 +0100
Message-ID: <20261221155107.151581686@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Ayush Kumar <ayushkumar2.0ds@gmail.com>

commit 06a514a3a8002195be545e99c5b9e9208a955e3e upstream.

LM93_INTERVAL_FROM_REG() indexes lm93_interval_map[], which has 10
entries, with a 4-bit field of the PROCHOT interval register. A value
of 10 to 15 reads past the table, and prochot1_interval and
prochot2_interval report whatever follows it in kernel memory:

  UBSAN: array-index-out-of-bounds in drivers/hwmon/lm93.c:706:26
  index 11 is out of range for type 'int [10]'

With the register at 0xfb the two files read 1685091679 and 7105653.

Report the longest interval for the values the table does not cover.

Found by running the driver against random register contents with
UBSAN enabled, and checked with the register set to 0xfb: 37200 for
both, and no UBSAN report.

Tested on Linux 6.8 with a simulated chip only, not on hardware.

The patch was written with the help of an AI coding assistant (Claude),
which also found the bug with a test harness that runs the driver's
own source against simulated chips.

Fixes: e46957edfb85 ("hwmon: Add LM93 support")
Cc: stable@vger.kernel.org
Signed-off-by: Ayush Kumar <ayushkumar2.0ds@gmail.com>
Link: https://patch.msgid.link/20261211202757.72180-1-ayushkumar2.0ds@gmail.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hwmon/lm93.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/drivers/hwmon/lm93.c
+++ b/drivers/hwmon/lm93.c
@@ -703,7 +703,8 @@ static int lm93_interval_map[10] = {
 
 static int LM93_INTERVAL_FROM_REG(u8 reg)
 {
-	return lm93_interval_map[reg & 0x0f];
+	return lm93_interval_map[min_t(u8, reg & 0x0f,
+				       ARRAY_SIZE(lm93_interval_map) - 1)];
 }
 
 /* round up to nearest match */


