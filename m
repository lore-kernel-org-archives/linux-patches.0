Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382701;
	b=TJppxWO9ltC4mRJrdglm5wb/7MaVrn4wN9onGbQUBr6ynneL7+mUXqrdzYgO/8d5qxtL
	 6G9a+/TVUIsZwQtvsoshfx1J/UyeAbIsKcz9VWDUFoxA1lho4JzsiQpxkx4Yz0yL8K5Um
	 MJ336R61cL/m8kSa8JjnP6VUmvkKYKltMLYbMvlysczAOOKq/O9fiVUhBRiVhdhszkEQ+
	 kOdPau4qBSXw5D/6OGqDED2CrSk1Sda7YK+cymVrCCP/90wrAitr2SrAWhiFgfvPoolM5
	 fSIyoLAHRukp7F0muvozcMqGmYtn7ntgQzVY+OEsazQeAqbnLrFiBACrjt7i6UHrs9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382701;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mFvvvVE8ka2PxZCyOQCnXSBSm5Iy9DtTsYmVSpiDrs8=;
	b=WSpEKZYMQMHarXYATvT8sxGDWU5Wrni7CrFOKKix+tNzBq5Tu/glrYFaN9nrm87gjPk8
	 0pEJfSx626Ty/EPLuSty+Q4D0VhTGDyaglWwlQi9MIvQ64wPRLrNHHqFxswsINp4ZrChO
	 D/NDwCZUWOwHE95vcJmj49DheLJnefw+vIkNAOmRQYMFTmwvDgG2s2yqO0rec/nwfzMVq
	 mxkPw0iXMltSBD40g7/mNGD16sMYQJgZmlt+T3PM/emWx9XWNykpR+nC7qqr7pWX7X8WF
	 7xCS5Frj9QChOrqQt2+hfpF2xS8wpqCkJjKMEIKjy3Mcz45BbKI3u4Z9F9czbfQ8msw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SoJbZGGb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4872606A322;
	Fri,  4 Dec 2026 11:11:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SoJbZGGb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D7751F000C2;
	Fri,  4 Dec 2026 11:11:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382701;
	bh=mFvvvVE8ka2PxZCyOQCnXSBSm5Iy9DtTsYmVSpiDrs8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SoJbZGGbpG7Qmr+0QxmrGWk3rMCe3rs+1qNFNnhrxQEC+yWjup8EWxquB+c3pu+WI
	 DeUyZ/xeYqJdZNrc38oeQfH/O+SKWSw6WwaU8eSiEK2z+e3xbRAgtfhkr0NxnUty5p
	 a3NnrIQjHQLoAFF6KaK02L4KOG4MoxGQibLfmpLY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Christoph Hellwig <hch@lst.de>,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 6.18 567/703] nvmet-fcloop: free the LS request when delivery fails
Date: Fri,  4 Dec 2026 19:07:46 +0900
Message-ID: <20261204100642.852615979@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Shao Mingyin <shao.mingyin@zte.com.cn>

commit 8c1f99419b6cc51892e259497c8e10a5d079621a upstream.

fcloop_h2t_ls_req() allocates a fcloop_lsreq from lsreq_cache and hands
it to nvmet_fc_rcv_ls_req().  That function only takes ownership on
success and returns an error without invoking any completion callback
when the target port is shutting down, the LS payload is too large, or
the target has no free LS request slot.  The error is returned as-is, so
the fcloop_lsreq is leaked; every failed LS during a target port
teardown or an LS slot exhaustion loses one slab object.

The target-to-host direction already frees the request when
nvme_fc_rcv_ls_req() fails.  Do the same here.

Fixes: 772042dd38ee ("nvmet-fcloop: allocate/free fcloop_lsreq directly")
Cc: stable@vger.kernel.org
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/nvme/target/fcloop.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/drivers/nvme/target/fcloop.c
+++ b/drivers/nvme/target/fcloop.c
@@ -380,6 +380,8 @@ fcloop_h2t_ls_req(struct nvme_fc_local_p
 	ret = nvmet_fc_rcv_ls_req(rport->targetport, rport,
 				  &tls_req->ls_rsp,
 				  lsreq->rqstaddr, lsreq->rqstlen);
+	if (ret)
+		kmem_cache_free(lsreq_cache, tls_req);
 
 	return ret;
 }


