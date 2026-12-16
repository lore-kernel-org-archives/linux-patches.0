Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436168;
	b=YQ++xwjErkmugeVzD2M9UMnYnjNvgmuwYEuwnE/m3g6eGI/laxRUynpnaHAraFBtyT4u
	 6HsqyFRstrehVKKTFBJqwl8jhw1ncpdluAA76jLSrwDbugXFRz3U5TmOXm9A4ScrOikUe
	 Qw/nT2XWYNzzyYeJCyLU9ZbW0ayZq3UeXy0bGRnlrh9XTFmqExQ5gPCjIAHYJtjLN2zIr
	 /r1j+N2xH9xOjsskpwcRUDf/XN/NnvIOkZqRtPScvYKrR8Y//6qhpurIYDYR3x/x2OEs0
	 76W/0AfbF+zP4rCIZgkVQ1diTj3pYgwePeGRdZUeAnzNUwBhhap7PfO42j9tvKAvBHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436168;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HEPca3OEPM5000EDQWtpF9JXeLskoYINksAyOaHlfjU=;
	b=3jci9plMZolqwRwSML7Ber65lYEN1g9lWj8U16jenhgw3YMdcnsMAjbDJf1Aeq8us4b8
	 M9qmulnkpZc2p5gLiPU3pX38/e+3iauljehrA5KPN9gF/sxXn4MXvoZwx4q4sC3mp8jOU
	 OU1LXHqMvW/VW+ZI33gNYZYMN6CnyxUbvyK+JCDGZhCd1ONNTDnYvCn/iO4sZsrW7PA5c
	 kkK30haD4pzUB5DZ/Fbnwu4pHLCTyMGZg3l4hneSEJLkhUBCxdB6sMiiqlmAiW73TKybd
	 4OAZYekIz5EJzMg5F0EIw49oRY/6zauTLBDDf93/GsgVuTDMa6KSQKPNTwjQo/XhqcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ou4XhbqL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5326E606A32D;
	Wed, 16 Dec 2026 15:49:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ou4XhbqL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 638841F01568;
	Wed, 16 Dec 2026 15:49:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436167;
	bh=HEPca3OEPM5000EDQWtpF9JXeLskoYINksAyOaHlfjU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ou4XhbqL1P+Y2lMFZvZS3hZ/rWoeLRgS6QE1+9Ie+sHirjONcscz86jfK9cQiLZJF
	 AbrGWnvD04KHcyBFrTHp1l2Moma7w3ZvJNcV4NzdMqlgIQvS3VtZdIApbgKNz7fEg2
	 4MKYMatLkBRXyHIT8xMRq/z5y4UZYAT5AubzUyZI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	James Hilliard <james.hilliard1@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>
Subject: [PATCH 7.3 0942/1124] nvmem: core: validate DT cell bits before allocating the name
Date: Wed, 16 Dec 2026 15:51:23 +0100
Message-ID: <20261216145406.406817302@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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
@@ -808,7 +808,6 @@ int nvmem_add_cells_from_dt(struct nvmem
 
 		info.offset = be32_to_cpup(addr++);
 		info.bytes = be32_to_cpup(addr);
-		info.name = kasprintf(GFP_KERNEL, "%pOFn", child);
 
 		addr = of_get_property(child, "bits", &len);
 		if (addr && len == (2 * sizeof(u32))) {
@@ -822,6 +821,9 @@ int nvmem_add_cells_from_dt(struct nvmem
 			}
 		}
 
+		info.name = kasprintf(GFP_KERNEL, "%pOFn", child);
+		if (!info.name)
+			return -ENOMEM;
 		info.np = of_node_get(child);
 
 		if (nvmem->fixup_dt_cell_info)


