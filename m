Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445568;
	b=dNWc1sjqc43LKSGs2O4xOEpWmEdKlUpwh9SobtOZOXmqvGh+63Mtvmg2zs5xqdp8REim
	 6oWkTblkNPaKwSetwRmPCE1X6hZFBc0MTBbJNgEo1GM5fMdMPXSjwCADj6bVyfrYLhiHL
	 tys5SoTzNmVFn5WXOlF3FXJVClZvfB+YMANUUmETeIbOEEMCJQ3vcRldUwlF9YE4wUjVH
	 0351UHe/dsLafp1BUEmu17NyVEoQSpn/dQGnmVWF1JGdQ107ViR4nH02xxE2OWMEyABg6
	 GiPZJDmMULe6fQBXz8LMXPgny4Xqkeby56ZICtsI+v+U3vck1/5W2gowJQc6LG2qDsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445568;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BeJmIxBa4RKx8axERe5wza5VXNWrHeLhfAjQhOPuwBo=;
	b=nZMfiorghBQaBaUXG1AsQUBjYP8JHp9Jqrv0pFWSOkTas9X9O5E61c0+jv0RarpeuwEO
	 K1RVXFGyDW/H9NZ3PWp5gRCflRGt17kcNl3lneWJ/rj9XvSoZcGD6luHmLleAmnx+pbKS
	 3Hs4FKRdRp9VWlG2c/iHsKle2ilSFdFD4G5o7gYgkZCcIm96dtGKtHadfH25rsd0erlA9
	 P88m1DmMUM+0YihBHNnmeH3cPNQOtQ18yecbXSNJqlkhYduvu4Ry+Zi0+HDTi7C4Z24mA
	 foKytPjdertb53+Wy+XQ5Gcef1QzjVQHSG37e+WRytoZOs/6nu42GlB+4Ntg8INEBvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bjQLMWwm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABCC6606A31D;
	Wed, 16 Dec 2026 18:26:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bjQLMWwm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AB741F00936;
	Wed, 16 Dec 2026 18:26:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445568;
	bh=BeJmIxBa4RKx8axERe5wza5VXNWrHeLhfAjQhOPuwBo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bjQLMWwmZncq2WL8cbeWRlfSucolub1BHx0rcLqAeW/ScXNQoc+WxBM3kIRbgAQa1
	 sfZaeZBvCf9zK2mpBA3IvWudj0VAolcmra7U2i4+4ZyhlUt7aeYflsF61fQe5DTFYE
	 AYC+Rf+Yk8MIqigrgSPBat0hOULXwsYmE/ltkAmg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhenwen Liang <zhenwenliang@google.com>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 6.1 508/540] nvme-tcp: avoid overflow in the R2T length check
Date: Wed, 16 Dec 2026 15:52:45 +0100
Message-ID: <20261216145300.247600760@linuxfoundation.org>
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

From: Zhenwen Liang <zhenwenliang@google.com>

commit 08be423d20e892e2606172cf69015d34ac170786 upstream.

nvme_tcp_handle_r2t() checks the R2T length with

	if (unlikely(req->data_sent + r2t_length > req->data_len))

data_sent is a size_t, which is 32 bits wide on 32-bit architectures,
and r2t_length comes from the controller. A large r2t_length can make
the sum wrap around and pass the check. Compare against the remaining
length instead; data_sent never exceeds data_len, so the subtraction
cannot underflow.

Fixes: 3f2304f8c6d6 ("nvme-tcp: add NVMe over TCP host driver")
Cc: stable@vger.kernel.org
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/nvme/host/tcp.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/nvme/host/tcp.c
+++ b/drivers/nvme/host/tcp.c
@@ -729,7 +729,7 @@ static int nvme_tcp_handle_r2t(struct nv
 		return -EPROTO;
 	}
 
-	if (unlikely(req->data_sent + r2t_length > req->data_len)) {
+	if (unlikely(r2t_length > req->data_len - req->data_sent)) {
 		dev_err(queue->ctrl->ctrl.device,
 			"req %d r2t len %u exceeded data len %u (%zu sent)\n",
 			rq->tag, r2t_length, req->data_len, req->data_sent);


