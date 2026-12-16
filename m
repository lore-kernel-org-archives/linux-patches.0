Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439624;
	b=wVkk/jX6knc+NZ9VhOYGeqA4Gq9Qe308EIdNjRnkgCk7zbWn9VpfDve3NJMC9lyopfrS
	 PpEnGq7h3VufLa6dTCEMBtPnch5bIuMbjdpMKsJ7MIEeFXznvTjKbZGDamCYpRzB0cZOU
	 2375i5UvI4/Ku83ZtKla6uSb+dBLTaKksJmzk9VSPzmQs43JotBJCYo8ppa/y89Ufod+d
	 o8mjUoATD+mrS5kobDdxir4MDztWr2geNgCh2I7b5uz94BifOPLZI44pU9bfIRujyC36y
	 uEFP7h/U1EJSU837EGwOnu/xP6UJGk1+24q36T99opgMC0mbs7J9qzYGCMCDJS5xcGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439624;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MPql8s1rvgxN+ekQPk2MxXfkei1xHipYzjYM/8AjTuU=;
	b=T7HRiT8CZw5UmNi+nou2UxWxIyvp5CaQuC1Tw1FkAwAHi9UVerh4Xk3dID5wKkPOul2l
	 bvE1zgzjxZC7NLI6VVpkEhGwBTRdNhRXi7h0qUkXMwngT/Bu9kJEB+KIxrrfTJzjfuiWR
	 6/WnFBSFYzrxsWZJE1Ff6d8rwVW671Pn73EBYBvSf+G6IGS//LCeS+dIS8Q8aXrVehhtO
	 x40clMx7Hjj8KxJMzafvm4TsZ5Yc5esKryZuW710n6SKG7QoMseRZXHNr8TXMHRv/LLTD
	 CoGkwsEKamx8SbXg7FcgwkrM75FkZedB0twCxNPS49zScGZ/a2rlYxk/soewTdN0tRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NZnabP7T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F35A606A31D;
	Wed, 16 Dec 2026 16:47:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NZnabP7T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62A5D1F00936;
	Wed, 16 Dec 2026 16:47:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439623;
	bh=MPql8s1rvgxN+ekQPk2MxXfkei1xHipYzjYM/8AjTuU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NZnabP7Tk+euHevyE/lvB/UQaixkNKArj2Rxr1GaOhayFkkqlDdcvewjVHp3mitDc
	 rXW/Kpo1MVMI7bK+59ZbZSc+uq5SCAUljrNFOjP/szfy3k2iL7PHM27yxhlzyf3QVN
	 7wKaHbyuT5XTljCpQqvjYQo2HMiuY/fuS35v54zc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,
	Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
	stable@kernel.org
Subject: [PATCH 6.18 715/986] EDAC/versalnet: Use designated initializer for rpmsg_channel_info
Date: Wed, 16 Dec 2026 15:49:34 +0100
Message-ID: <20261216145346.050256786@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>

commit 348730838f0f742ad496d1165eb011b7ecaab031 upstream.

Replace field-by-field assignment of struct rpmsg_channel_info with
a designated initializer. The old strscpy() call used strlen() as the
destination size, which truncated the channel name. Use the string literal
(via EDAC_RPMSG_CHAN_NAME) in the initializer so the full name is passed to
rpmsg_create_ept().

  [ bp: Drop EDAC_ prefix and align members vertically. ]

Fixes: d5fe2fec6c40 ("EDAC: Add a driver for the AMD Versal NET DDR controller")
Signed-off-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
Signed-off-by: Borislav Petkov (AMD) <bp@alien8.de>
Reviewed-by: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
Cc: <stable@kernel.org>
Link: https://patch.msgid.link/20261118142213.100581-3-shubhrajyoti.datta@amd.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/edac/versalnet_edac.c |   14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

--- a/drivers/edac/versalnet_edac.c
+++ b/drivers/edac/versalnet_edac.c
@@ -70,6 +70,8 @@
 #define XDDR5_BUS_WIDTH_32		1
 #define XDDR5_BUS_WIDTH_16		2
 
+#define RPMSG_CHAN_NAME	"error_ipc"
+
 /**
  * struct ecc_error_info - ECC error log information.
  * @burstpos:		Burst position.
@@ -713,21 +715,21 @@ static int rpmsg_cb(struct rpmsg_device
 }
 
 static struct rpmsg_device_id amd_rpmsg_id_table[] = {
-	{ .name = "error_ipc" },
+	{ .name = RPMSG_CHAN_NAME },
 	{ },
 };
 MODULE_DEVICE_TABLE(rpmsg, amd_rpmsg_id_table);
 
 static int rpmsg_probe(struct rpmsg_device *rpdev)
 {
-	struct rpmsg_channel_info chinfo;
+	struct rpmsg_channel_info chinfo = {
+		.src	= RPMSG_ADDR_ANY,
+		.dst	= rpdev->dst,
+		.name	= RPMSG_CHAN_NAME,
+	};
 	struct mc_priv *pg;
 
 	pg = (struct mc_priv *)amd_rpmsg_id_table[0].driver_data;
-	chinfo.src = RPMSG_ADDR_ANY;
-	chinfo.dst = rpdev->dst;
-	strscpy(chinfo.name, amd_rpmsg_id_table[0].name,
-		strlen(amd_rpmsg_id_table[0].name));
 
 	pg->ept = rpmsg_create_ept(rpdev, rpmsg_cb, NULL, chinfo);
 	if (!pg->ept)


