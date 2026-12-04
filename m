Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381406;
	b=rp5xFZCRMVmYMjIk70TdkkKz7EcdhhskS2pUmB6CVbPNWMu5icNGQbdpPxGHdRz6r3An
	 foeXXdDsR3HW1/XfAWay/Z7u7JJJLA3VCNe3ypXcBKnSBdZIiMscvfJYbAbb4gZt/I0yx
	 GG3LYsXQMFtiOScd8YsgtAtz81vNV1CLajEDlX4lo25A/C8DeBHJp9mAdm/3ydzKY7VH9
	 6CxjQvXpvocNKYBJ0GokbYN4cNJfq+xkHbHnOEU8eYsjQQyA1B0qKlcdVIbAx16mXXZqB
	 ifJm7MR/aWErhWbNHYdcECprXtGcLU3/bkR/69KTJyLCyWW2u9AY5JOSAxIcx2alPLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381406;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oa7L5CPvY+PtyKhDmbH2THOj9tCHF9ppIdIt/xYZ6mw=;
	b=hbQEeiL/aiObg/ooS2MnHJfzdqixjnMh+s2akGvKkHXwWDx6K792g8/NooUxHpJmPQPv
	 BJziWRrZMQBA1RMJtYqCV0lc3yFKq0Dvaa+3aKE8tbCgqUq9A4Tnbvq2Oqg0Bk6NYLOJe
	 VU6hFZS/bJmu7XdlZnSi4rsuIUTwjTXKpwlfTTRSoOapPuONNCazuRaJdJeHdDbMBIw7i
	 jOBxiCHnGtDb7HuZB2FOu5ioM2flhiGR1cg30Vxyy0d2BG+fKk6NTzz2uMtIG+9mp+ICI
	 L0Z8LbLCRbxaJw94BMm8JYxl4UTbu4ToNFkF9j6/E0ahc7Ez4MCVQsnW4qlbLxN48mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GlCVTIed;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4049606A339;
	Fri,  4 Dec 2026 10:50:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GlCVTIed
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E34F11F00931;
	Fri,  4 Dec 2026 10:50:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381406;
	bh=oa7L5CPvY+PtyKhDmbH2THOj9tCHF9ppIdIt/xYZ6mw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GlCVTIedwGhHLdnA0qEvH6vdVlFGPI8Oq4oztruQvk6KV4anA0Eg+agdM/164g3Fn
	 hlFbsd+zHk1FJfv6bRb0rSKx0JHtGqvaAPTx1paUzm6BaQTUgHg9EhzykYT1m2RlZM
	 jUBD9oiiMYSWRJ4gpOz4Ab7O2zslSJz9vF5uYMj4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Michael S. Tsirkin" <mst@redhat.com>
Subject: [PATCH 7.3 689/742] Revert "vhost: split out-of-order used ring batches at every wrap"
Date: Fri,  4 Dec 2026 19:09:13 +0900
Message-ID: <20261204100653.356879133@linuxfoundation.org>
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

From: Michael S. Tsirkin <mst@redhat.com>

commit 9842e945a0991c81993ce50926cc5a277ec1e5ba upstream.

This reverts commit 5570a998b884c988dbe105430d7e2d8e9411e37e.

Commit 5570a998b884 ("vhost: split out-of-order used ring batches at
every wrap") addressed completion batches larger than the ring on the
out-of-order path, but did not cover all paths (such as the in-order
dirty-log replay loop).

Revert it; a follow-up patch will address all paths in a more consistent
manner.

Cc: stable@vger.kernel.org
Fixes: 5570a998b884 ("vhost: split out-of-order used ring batches at every wrap")
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/vhost/vhost.c |   15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

--- a/drivers/vhost/vhost.c
+++ b/drivers/vhost/vhost.c
@@ -3137,21 +3137,18 @@ static int vhost_add_used_n_ooo(struct v
 				struct vring_used_elem *heads,
 				unsigned count)
 {
-	unsigned int n;
-	int r;
+	int start, n, r;
 
-	do {
-		unsigned int start = vq->last_used_idx & (vq->num - 1);
-
-		n = min(vq->num - start, count);
+	start = vq->last_used_idx & (vq->num - 1);
+	n = vq->num - start;
+	if (n < count) {
 		r = __vhost_add_used_n(vq, heads, n);
 		if (r < 0)
 			return r;
 		heads += n;
 		count -= n;
-	} while (count);
-
-	return 0;
+	}
+	return __vhost_add_used_n(vq, heads, count);
 }
 
 static int vhost_add_used_n_in_order(struct vhost_virtqueue *vq,


