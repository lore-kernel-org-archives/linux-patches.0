Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868891;
	b=RSOZIXwIc96KDTMgTA0n3cR040WeGR03+8TPtfyzW0JiwAffB+hZLznW0wYEVgDZqyzb
	 CykTDrClLmmxmgvidJ3Nq+4KvM1MY6nR0OSGQcit6a9jrOjDxt626tGel/Pw5TRhHtop8
	 7WnDT924FwVXPVmwgKRZFgE1VwCkVioyyEk77dnoTrdKWbE3ff2Q/jnoIqBG03tj3ACfV
	 opj0hi9D0YlVRsuwwMD0ArhCUf6FZTa0r1IxGB3nr6yEoPAH0aJ7P05x6Cb4KZphim+pm
	 ZoJsnR5PDbjbXqpz6Wv4TdSpNnkj+3QbpLfXnUG+fyYRxHvpsn4+ZOJNkdb8vEwNslA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868891;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZCPLm9OBF6kNm5lmgAa0uCok/lpQc27KrjvNB+kb4L8=;
	b=zSg/D+CXsbOaJQjXNzi+ptKHeHmuxx6xxDHdM6u4k0cmziwB81dexAdyOTt6Jz/2bYG+
	 wmjIF0/sW8Rv74YdcYxx/3oV4WBIzVimjf3sSWvwY/Cruz5sI3wd7uiGZ08+pWXRbIac1
	 OhSA+8c11JeHnC6Uw0tm3rx9L89kFcx5ptZbiSehjmzPUBuPmTPrjyrCX0iYXpHg5aJCW
	 pnLh7TpufDQ8Ohm4Ufj31AVtnHo7CAQ3lIiGru6Oyq2jSZPOTndrjJnmZdbIhdpcUKBJW
	 W3fDd460Wod/kFL5TLhmXo82bulMSpk7Q3QLSLrmjbuNkh3Gkc6eX0t2B94OG+lxQhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bE8hQF6Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54F3C606A31A;
	Mon, 21 Dec 2026 16:01:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bE8hQF6Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7FB21F000D9;
	Mon, 21 Dec 2026 16:01:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868891;
	bh=ZCPLm9OBF6kNm5lmgAa0uCok/lpQc27KrjvNB+kb4L8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bE8hQF6QqD6AP82GYR+eajO/T4yWZsn3496g5NF+GzC6JKiRtzjYZ+Byrp70YtwGP
	 AcG46P/XvIOC2JBQNXZMaLPi9RldzG9UlSn7AuvTP9Q19qe3O8ar6qG75cE8uzlQpE
	 Wmru4epcMGjBFBZTEQTscqIBcOrAfLZw0UaNZdJs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>,
	Dave Airlie <airlied@redhat.com>
Subject: [PATCH 7.3 171/359] drm/nouveau/bar: order BAR2 WC writes before the GSP-RM flush read
Date: Mon, 21 Dec 2026 16:51:11 +0100
Message-ID: <20261221155110.045152569@linuxfoundation.org>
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

From: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>

commit 41f000256e9545e9a06aa412cc62e796953ce694 upstream.

With BAR2 mapped write-combining, both BAR2 data writes and the
bar->flushBAR2 read in r535_bar_flush() target WC memory. Callers such
as nv50_instobj_release() only issue wmb() before nvkm_bar_flush(),
which orders stores against stores and does not prevent the WC flush
read from issuing ahead of prior WC writes.

Issue mb() before the flush read in r535_bar_flush() so prior BAR2
writes drain before the read is issued.

Fixes: 4ffab70118f8 ("drm/nouveau/bar: take the GSP-RM flush pointer from the BAR2 io_mapping")
Cc: stable@vger.kernel.org
Signed-off-by: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
Fixes: 5bf0257136a2 ("drm/nouveau/mmu/r535: initial support")
Link: https://lore.kernel.org/r/20261215193227.60877-4-mohamedahmedegypt2001@gmail.com
Reviewed-by: Dave Airlie <airlied@redhat.com>
Signed-off-by: Dave Airlie <airlied@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/bar.c |    4 ++++
 1 file changed, 4 insertions(+)

--- a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/bar.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/bar.c
@@ -44,6 +44,10 @@ r535_bar_flush(struct nvkm_bar *bar)
 		return;
 	}
 
+	/* Ensure prior WC BAR2 writes leave the CPU write-combining buffers
+	 * before the WC flush read is issued. wmb() only orders stores.
+	 */
+	mb();
 	ioread32_native(bar->flushBAR2);
 }
 


