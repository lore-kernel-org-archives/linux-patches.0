Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869788;
	b=VCl99v09MiYl/eGn0AsOoBo3Nv2hnQk3hDSZHbBV9JboIQu7uC2ANn1AA79xlZxXwh1h
	 1trWjAJzVzI52Asl+gtJJ92ZJSfV8g/wk9N53Ncw1BRUP8t0IKwaqYGUKghcUOhlvwjrB
	 qYkCqxmfheHnWzDHPfivw6kQS/vJNw3j74rFS5SCFX1XIrPxnDmSNbFzprYgWx5ehTKAh
	 69GN42uoeNn3uVAATE3GmP9D7/e9GmSphFl/VFjm9bChmQBb+UE6TJuU89JdNxXKnxVn4
	 1oFOWPhBp71ZgUePy+vRSBjsCzbAS4kO8rI22V5RdiF+h9qJl+MB5zLP0PnsbetAIDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869788;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Em9J5fY1Q/90oFqPxs/Ax72UCPzsJ9OR+RssY7TrC5o=;
	b=Ic0BZ+8Qx0gJP6Y5QjzJ5AZel/pgynKLI31P/dLZa33PiIBEuzoT2WNMl4ao2i3SmFKX
	 smEHOz2gLiacY8MvdOkyJ0u+GgMZ6K49vpsRMRR4xfAMGNyDJprVLAC651DtiK0ktZGLP
	 uugfKvWnDPjiVRCFbdAQ2bQQKNLMYIz9h+tUdZ2sKNSw4XB3B7mY7OXBhUU6mU/rRJh+M
	 YXpC8chKi63WeUMHE2BqiK+e2Buu7jNQSsiPO6jgHM7o9uXvn0ZbxwC05rrZwH7JjfF8q
	 VqBxRybgaD7HcEwVhdh4MEYf4g/VeoIs4CZqeayhd72EbynGjFp6Xw4mH/Wu+/n9ivw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NedheqXG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15C5E606A31A;
	Mon, 21 Dec 2026 16:16:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NedheqXG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77C261F000D9;
	Mon, 21 Dec 2026 16:16:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869787;
	bh=Em9J5fY1Q/90oFqPxs/Ax72UCPzsJ9OR+RssY7TrC5o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NedheqXGjKmczLm16Av0jscABAu1VywnMW7zLji3aO47JdYGLxBIRHhPjgPWK6Ps+
	 hhdKt4wIBoo8yH1Z9qjkLWpzAY+Yb3wi8zUV9N5BhPJ/bwyJ92bhJz7oQX7vJNdxXE
	 b1HYYq72kkvvrtsyWgWxeOI/rC8+BEG9zvKRrp3A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 131/336] nvmem: core: put the child node when the cell name allocation fails
Date: Mon, 21 Dec 2026 16:51:12 +0100
Message-ID: <20261221155106.383013144@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

The backport of commit 93d898d682dd ("nvmem: core: validate DT cell bits
before allocating the name") added a -ENOMEM return to the loop in
nvmem_add_cells_from_dt(). Upstream walks the child nodes with
for_each_child_of_node_scoped() there, which drops the child node on
that return.

This tree still uses for_each_child_of_node(), so the new return leaks
the reference to the child node. The other error returns of the loop
put it.

Call of_node_put(child) before returning.

Fixes: 7472e69563d1 ("nvmem: core: validate DT cell bits before allocating the name")
Reported-by: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Closes: https://lore.kernel.org/stable/f7b85d8f-ee5c-4cd5-84c2-f0e784a14866@oracle.com/
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvmem/core.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/nvmem/core.c b/drivers/nvmem/core.c
index 0106b6feb9cd1..4fae6531b85d5 100644
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -829,8 +829,10 @@ int nvmem_add_cells_from_dt(struct nvmem_device *nvmem, struct device_node *np)
 		}
 
 		info.name = kasprintf(GFP_KERNEL, "%pOFn", child);
-		if (!info.name)
+		if (!info.name) {
+			of_node_put(child);
 			return -ENOMEM;
+		}
 		info.np = of_node_get(child);
 
 		if (nvmem->fixup_dt_cell_info)
-- 
2.53.0



