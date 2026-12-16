Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439640;
	b=ChGyuHTJuQGg4/lMt0dRwq2s7Xo8w84ifjNPHj3Bf2mX3jA1LkZHI7K/aDtiCHZTolFn
	 W9G/sV3BKVGRKBuWocfPpavspbzopz7x8MAkoyOdfKqfYHubkx5Z65fTrRCR9bfpodaDw
	 Y0Gdlue3N4er1SqzD7mjTAA9J8T+cGbTgJ+AYh5WepWh/rMZgByAP2G2M+C8JRIXbnmod
	 JjzowiWBtMLEpPcG5aWmSaNrnLXb8QlC4BXCbfCngCZMNc398V97HtgLBQ3Edf5pPJUUB
	 Cr14UNIuYjOJVHsIwtORcdG48TbjG4rURFhxONkkIKyduZNKJaXLC7wXQnJYnIyFcxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439640;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bFKzh07e4GOg4wIOa3DKoqyrHM3k3ubaAaoj9VVDPlk=;
	b=bH/f1EJ3KVqYchloSc6+oU1OFzaArgZR8yEeIRnKUZgzlfBcQLmC28qRKfIisq5KA8uD
	 +5kEbjwqZ3F332ZPoJ555p5dFTk7BG998+sC+Sje91a3p4OttQAE5aRRCIQiI9gfOPdeC
	 5WgQ4vNshaJ5PVZy1iHm61f/pWB3qSPcJvX+AGKgQOW6HwZFR/OgjKmGm0SxsDpvrgL9F
	 TawxTvu4OYrF5y4qTTi/vYyTA3HYAMoITTPcwKy6VMHYHl3+oorNFaUvSpkoAtaI3pLRz
	 YyiNH2s9ozN+6r1tXof8MlRlXNK6QSpbXIuBFtJwFgFQcGqwS1VSjoQkSmOiOuhQqqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SqnnIppG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0A5B606A320;
	Wed, 16 Dec 2026 16:47:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SqnnIppG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D26E81F01567;
	Wed, 16 Dec 2026 16:47:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439640;
	bh=bFKzh07e4GOg4wIOa3DKoqyrHM3k3ubaAaoj9VVDPlk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SqnnIppGK3bHpDtWtahOC+/XFmcv8md3VTYXk8SzX6flSXmQ6Vg/8cYiTJci8FRkD
	 hhz0T3/FERTx7O7DqpsVPQ2S3wx/41mXKuC4wDEAccw8rYqbVkAlBqNuAcag5xgz7F
	 mJtgtmjgj2HIeXpgMh5RBYuemBZ0VMXvCciWiL6Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhu Ling <zhuling2709@phytium.com.cn>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.18 770/986] mmc: core: Mark the end of a truncated scatterlist
Date: Wed, 16 Dec 2026 15:50:29 +0100
Message-ID: <20261216145347.375127262@linuxfoundation.org>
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

From: Zhu Ling <zhuling2709@phytium.com.cn>

commit c4951075e3e0e94ec928f8bd71587840c8c5f806 upstream.

mmc_blk_data_prep() maps the remaining block request before trimming the
scatterlist to the size of the current transfer, for example during
single-block error recovery.

When the transfer needs fewer SG entries, the trimming updates sg_len and
the length of the final retained entry but leaves SG_END on the original
last entry. A host calling sg_last(data->sg, data->sg_len) on this list
will hit its end-marker assertion.

This assertion was reported during read recovery with a Phytium host
driver in a vendor Linux 6.6 kernel. The same trimming logic is present in
mainline.

Mark the final retained entry as the end of the scatterlist. Subsequent
blk_rq_map_sg() calls can still extend the list: blk_next_sg() clears
premature end markers before advancing to the next entry.

Fixes: 6a79e391df29 ("mmc_block: ensure all sectors that do not have errors are read")
Cc: stable@vger.kernel.org
Signed-off-by: Zhu Ling <zhuling2709@phytium.com.cn>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/mmc/core/block.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/mmc/core/block.c
+++ b/drivers/mmc/core/block.c
@@ -1509,6 +1509,7 @@ static void mmc_blk_data_prep(struct mmc
 			data_size -= sg->length;
 			if (data_size <= 0) {
 				sg->length += data_size;
+				sg_mark_end(sg);
 				i++;
 				break;
 			}


