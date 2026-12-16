Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444442;
	b=zs63CxGoiiVS4wztykMUDwNpxqsky76ZJnOYFOByvH5uC3SByDXeUTSJ6kHfcnQ/XklM
	 7NfApO3wWilpgZ2zcmf4Ke8dChthp6HoQyHYLI3vA1+5E5ZcmdGoaZ2GoSAYCAovVibA6
	 h5tpOGuLl3Q9D2ggbEub6ZJL3RM4tf2zJZtCVr69sAlhJ0nybZpAw7Vj54PkpNRGlQsBX
	 4s6QIEhs0TbVu1rW32NzVTcUShZoUA22sNZR2OGdqcns5Q9xrLobp62EajsW8VrSdkcK4
	 d2596A83ei3dAmj6DW5bsRthVZmG8QFk4QYDU2UUcFTP5Y64L7/knEG9rknJtPlVOsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444442;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2xnAn1nznsniPZxxXGdeCE3IZ/2eBugiUKoWSgA1Yyw=;
	b=RTry5UKWZJGV2iXY6NKlCVykD4B9SXd5JfPp7mi6fnSsmPq9aojAsz1LZfICOBy+nhlq
	 SUIEfIbw+nbhVHKLQyh+Eli8KkafJNYPWta7uy9I7C3/Kxu2ceN1p+87qqyn+rwUwhwMN
	 mNNP+VA+vcujOEaalh2sPRUhyQEONxd2wwYO9Wt3iqLCNPOwVmsWOzpoQap7tETkgRNhz
	 r+qiseOk9+r+3U0TDwAG28xU+fInSCI2lpYhMKqUWcal1NtVImwxS/6O8qHI8rpdp6rDA
	 VNaRFNm3ZFNw1O0LGzgztXsS74RYU0CLO6qk0cqlYJqQjBUF86iHU1xvK1UkPpL4W1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EyFI2UPu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D42A606A6A2;
	Wed, 16 Dec 2026 18:07:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EyFI2UPu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 591861F00936;
	Wed, 16 Dec 2026 18:07:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444441;
	bh=2xnAn1nznsniPZxxXGdeCE3IZ/2eBugiUKoWSgA1Yyw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EyFI2UPuSaIJn3DcFUHWw7iaDpKhOftkZXzbNAeex3TxJ1UXnuwzegQ3STiOiSe5y
	 uJ7uKRalWaxsjb50UbkuvjWvMPEC8/C0Bp0tjHw24PhV9wvSJX9R8NbAy5flDbldR6
	 BHKlQVwfjY/qQOppqwhI6gROA81Z6Eb5leJB27QE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexander Egorenkov <egorenar@linux.ibm.com>,
	Peter Oberparleiter <oberpar@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 109/540] s390/sclp_ocf: Fix calculation GDS values length
Date: Wed, 16 Dec 2026 15:46:06 +0100
Message-ID: <20261216145249.057970430@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

From: Alexander Egorenkov <egorenar@linux.ibm.com>

[ Upstream commit 7c102427a00a2521b5a43bd4c9024de6d90b53c5 ]

Fix length calculation for HMC-network and CPC names in OCF event data
by excluding the GDS subvector header size. This prevents a potential
invalid read access beyond the available GDS name data.

Signed-off-by: Alexander Egorenkov <egorenar@linux.ibm.com>
Reviewed-by: Peter Oberparleiter <oberpar@linux.ibm.com>
Fixes: 7eb9d5bec552 ("[S390] get CPC image name")
Signed-off-by: Alexander Gordeev <agordeev@linux.ibm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/s390/char/sclp_ocf.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/s390/char/sclp_ocf.c b/drivers/s390/char/sclp_ocf.c
index d35f10ea5b521..fe4a071013617 100644
--- a/drivers/s390/char/sclp_ocf.c
+++ b/drivers/s390/char/sclp_ocf.c
@@ -66,13 +66,13 @@ static void sclp_ocf_handler(struct evbuf_header *evbuf)
 	/* Copy network name and cpc name. */
 	spin_lock(&sclp_ocf_lock);
 	if (netid) {
-		size = min(OCF_LENGTH_HMC_NETWORK, (size_t) netid->length);
+		size = min(OCF_LENGTH_HMC_NETWORK, (size_t)netid->length - sizeof(*netid));
 		memcpy(hmc_network, netid + 1, size);
 		EBCASC(hmc_network, size);
 		hmc_network[size] = 0;
 	}
 	if (cpc) {
-		size = min(OCF_LENGTH_CPC_NAME, (size_t) cpc->length);
+		size = min(OCF_LENGTH_CPC_NAME, (size_t)cpc->length - sizeof(*cpc));
 		memset(cpc_name, 0, OCF_LENGTH_CPC_NAME);
 		memcpy(cpc_name, cpc + 1, size);
 	}
-- 
2.53.0



