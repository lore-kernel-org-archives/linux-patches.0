Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442171;
	b=SwnRPQetC31A/Qu+PoHIC1ehnThWdZxMOEBhI7tiiSRj6MywHXa7B7cAO+0HHmGmNra0
	 k8sS8/5GK//7bX+rljebBxYt+9JtfkRx6xeRhYlH3CWWc8YnCbIv9YQGvH1Yam31M1sw+
	 8qWUsD7Y25XQIJyZaJtjiPu2vQqnRq4LgqnXDfg8lWq6j6ES+BoGk40vP3A6n1ad/8GEJ
	 fGul0bUzycF1BlLc6iUJmzyG3QNeyE/YjvORvMJpU9Vp1ak2r70tA5CzYuo5C6qVUBRvX
	 COYMiwxtDj29RiQEEodLEk5G1/kevRByNHQdLEP/lfiYxFKo6ziXPXUn6ete5gU088A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442171;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fAYs5swlBgC9YwgECOp3A0OfQyA+s+vKKB2qeevhTLQ=;
	b=XrVzh0l5OMIkp/v689FDtn77zHVXij3xOD0IGOxAP+zfLU+6xAPaQvhY6qh6armebPkT
	 e5ZeHIdRnkK7YCY8cp8y1wNMO+/MPAKqRnaws+QrXCitLJulE0BmTPGlFA+beIEoe73Jy
	 8lTh6uvJQRPv+1hCTh7FcB+wp6k2DZODxWvZyyxZ2WQ9Mv3BK/AvHliwgxS66O1WYuoVv
	 SL6YvQXmmnWWFSsSHUSb92q8YBg17SqsH9A3Sy1rGkRy3v0Ay9saHNgnuYTh/bDWDDhLr
	 TCMjJGH2S1V6enlHn6QaCqeWfRZOzZNFK5k9xNXe9wNFp/3rqJklppevUHrFqsRkHsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YDfBDx+X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDC4E606A31D;
	Wed, 16 Dec 2026 17:29:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YDfBDx+X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C8B11F00936;
	Wed, 16 Dec 2026 17:29:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442171;
	bh=fAYs5swlBgC9YwgECOp3A0OfQyA+s+vKKB2qeevhTLQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YDfBDx+Xg4qC3Z1EAhVOLHcVuecjGjzDWpAzvLyWzjeNx58x7EMQdyU0bQId6a5sq
	 O2zztKOicjR9zCg4rjAcTTdQa5H5oESXPZzKMMMnPHyyZ9aXX6XKKpOFCqSZ7mJnZ7
	 26O8mCebpgiMblFMHEgzAt5i2BBm7MkaTFAbQ74M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	James Hilliard <james.hilliard1@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>
Subject: [PATCH 6.12 687/747] nvmem: core: validate DT cell bits before allocating the name
Date: Wed, 16 Dec 2026 15:52:37 +0100
Message-ID: <20261216145323.844379067@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

From: James Hilliard <james.hilliard1@gmail.com>

commit 93d898d682dd0e514dde9ed3af95b0cd81fa1574 upstream.

An invalid bits property makes nvmem_add_cells_from_dt() return before
it frees the cell name. Allocate the name after validating the property,
and fail before invoking the provider fixup if allocation fails.

Fixes: def3173d4f17 ("nvmem: core: Print error on wrong bits DT property")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/r/sashiko-outbox-219531@kernel.org/
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
Signed-off-by: Srinivas Kandagatla <srini@kernel.org>
Link: https://patch.msgid.link/20261201232657.537736-3-srini@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/nvmem/core.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -832,7 +832,6 @@ int nvmem_add_cells_from_dt(struct nvmem
 
 		info.offset = be32_to_cpup(addr++);
 		info.bytes = be32_to_cpup(addr);
-		info.name = kasprintf(GFP_KERNEL, "%pOFn", child);
 
 		addr = of_get_property(child, "bits", &len);
 		if (addr && len == (2 * sizeof(u32))) {
@@ -847,6 +846,9 @@ int nvmem_add_cells_from_dt(struct nvmem
 			}
 		}
 
+		info.name = kasprintf(GFP_KERNEL, "%pOFn", child);
+		if (!info.name)
+			return -ENOMEM;
 		info.np = of_node_get(child);
 
 		if (nvmem->fixup_dt_cell_info)


