Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380076;
	b=D3biVhfhtI60jUNYbJw2BsMiJHgHeMigdiNFgB9Km3MPNK0j6YwNwv6SINwRP5Lj7MjY
	 btslVyzuuuQyKLGRUEIn1zO5/HQ/EGRYa+v7gE8DgpRf4dx7VxaysSIXuuR58sJzYbYF9
	 OIJBAOXQrF10yDzwOaIL3pEvgk9Oib7NEqbyVB1yJHLQxgfW4/NkzzTC9duHJdqHOTnVa
	 n3dBCD1egjvp2E2hTTQh6YJfHSMqoIDOaIrj+dzO58r0yaUO6BXdX+U7RPk77pTVILcpY
	 gBrvQ60YG3odL4xhZki9yzK78YF0Jk4oHUTeu30kOK/tbMS5QVAY8JJWTZQVjsgu3nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380076;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QTYL7Ae3vxkBJBcHXTVXOri4ngOebftE9F8BP5H2tJw=;
	b=IwHPit/0oL13PkvrV8rlfSRI+9xDATl0zUCuUmPjx7gqtyjl4hTcjBt6R7JOwyrs8Tcx
	 MyApuotCK4rcBKfvKzTLEODVjeHg7kcbtWJfk4L9q2cu1Zdrmic3xAa9mxKHt4k2nyx2j
	 XX9D7uK0fm+IlMVzLF5stB9BTegnHd6wILzdD1zLetuv2oH7erq0y9eEfjjQsv0qO5z2p
	 hmGwUHRVomrDZ0HXxy/YxjrYcitjr1vHibtsZ+pyDPnzriLtFL6vgEBjRVN+knn3qxJm4
	 H+7+uu940BabWnXfbZy59Mzx9HYE/vtNg+c3P/LHBcESwwM5gLLd+3lPU16kQi0Tizg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bPcDM23k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 631A2606A322;
	Fri,  4 Dec 2026 10:27:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bPcDM23k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7C0D1F000C2;
	Fri,  4 Dec 2026 10:27:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380076;
	bh=QTYL7Ae3vxkBJBcHXTVXOri4ngOebftE9F8BP5H2tJw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bPcDM23kRAebbVKfpClVPI5R5m98OF3zKAWtlU/fjlZh9S1FsWlphTqMN1B8Ee3Bs
	 GTy8Lll6xndAP+xli1P2gRetP4ef9LRKyc4vz90UHhOD+2dI93c+NRdRvhzxQmEfgp
	 bktLuhuYqSX1B8D20pgZ0ykE7v5q6a2hOjk8Nugs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 116/742] s390/cert_store: Fix out-of-bounds read in pr_dbf_vce()
Date: Fri,  4 Dec 2026 18:59:40 +0900
Message-ID: <20261204100638.212392384@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Heiko Carstens <hca@linux.ibm.com>

[ Upstream commit 539cf27f0b090d84438b7da9045a271a947192ed ]

pr_dbf_vce() dumps the last 128 bytes of the certificate data of a
Verification Certificate Entry (VCE) into a debug area.
However the address calculation is wrong: vce_length is the length of
the whole entry including the header, while cert_data_buf starts
behind the header. Therefore the dump starts at the end of the entry
and starts reading behind it.

Dump the last 128 bytes of the entry like intended. Limit dumps to the
data length.

Fixes: 8cf57d7217c3 ("s390: add support for user-defined certificates")
Acked-by: Alexander Gordeev <agordeev@linux.ibm.com>
Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
Signed-off-by: Alexander Gordeev <agordeev@linux.ibm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/s390/kernel/cert_store.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/arch/s390/kernel/cert_store.c b/arch/s390/kernel/cert_store.c
index 8b7216710e187..ec5d82aee1c20 100644
--- a/arch/s390/kernel/cert_store.c
+++ b/arch/s390/kernel/cert_store.c
@@ -181,6 +181,7 @@ static void pr_dbf_vce(const struct vce *e)
 {
 	unsigned char vc_name[VC_NAME_LEN_BYTES + 1];
 	char log_string[VC_NAME_LEN_BYTES + 40];
+	u32 data_len = 0;
 
 	pr_dbf_msg("VCE Header:");
 	pr_dbf_msg("vce_hdr.vce_length: %d", e->vce_hdr.vce_length);
@@ -206,11 +207,13 @@ static void pr_dbf_vce(const struct vce *e)
 	debug_text_event(cert_store_hexdump, 3, log_string);
 
 	/* Certificate data. */
+	if (e->vce_hdr.vce_length > sizeof(e->vce_hdr))
+		data_len = e->vce_hdr.vce_length - sizeof(e->vce_hdr);
 	debug_text_event(cert_store_hexdump, 3, "VCE: Certificate data start");
-	debug_event(cert_store_hexdump, 3, (u8 *)e->cert_data_buf, 128);
+	debug_event(cert_store_hexdump, 3, (u8 *)e->cert_data_buf, min(data_len, 128U));
 	debug_text_event(cert_store_hexdump, 3, "VCE: Certificate data end");
-	debug_event(cert_store_hexdump, 3,
-		    (u8 *)e->cert_data_buf + e->vce_hdr.vce_length - 128, 128);
+	if (data_len > 128)
+		debug_event(cert_store_hexdump, 3, (u8 *)e + e->vce_hdr.vce_length - 128, 128);
 }
 
 static void pr_dbf_vcssb(const struct vcssb *s)
-- 
2.53.0



