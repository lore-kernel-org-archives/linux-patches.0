Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913696;
	b=MKzITJu+P1qGCbiARnOcSsifTD6W17hPzJdnfJfrN9d4hwaZNdxWyJ+EaxHn0rrwu4wy
	 inmvE7IO721NyyzivRB9NE+Pv2sQVTpDywngIeRpPLQCB/nyH468xLwbgIbKXSZmKzEP9
	 RGmnrNAnaHKlAuUCTeKAnsE0DypJ5m7AMw4ExfR6NXFKyk/u6mShLSBaeoVY7iKpJqV0F
	 btnjt15wZ+iIS78yiuqGpdFkJ98QnaS1aJDydTPfy+GCnpfLXDjTf4KfO58Xn/pNcgSd3
	 sT5sBTlwezy8UBz8nVUO7rZivxuIfBKq4mDEmvqDNu8/eAQvl3yAiFQWJ8U4jV0t0sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913696;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jJNFwfzFKIKZZzoT3+Gi0cLCPgcP73oPrxO5tl/uWCw=;
	b=xNmnFb2EcpXF1H7SXskJTw1hObXjnxKfUcLjl7TYdqeHlX1Z+MmWSLoOuQ5O9lzn7LY4
	 d1z/vOqUnV03VOozDmRv+Co7qGqH9f2gLew12JVDmm5WiXdXhhbNqewnhtfXbxAg7bIVM
	 wW97vjjlJ55rafWYz2eISFaEoF9OROSeDWwCvgsZOyu1ovYtFPMKzUK2YfqSSmUXFJvX9
	 WqKn+JXRVsr4xQvZ9gkzlhGZOt9+JpY51X7YqEI9YJthjeRrm9ej98cm7RRebUP+AbTLE
	 1ZubaHJtV3mZUmKv6xFKmtUK0vUDmf0qhb16uU1TETdTSZoaory7hN2+EpKylGgbvtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=b+mfMbPo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C903C606A325;
	Thu, 10 Dec 2026 14:41:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=b+mfMbPo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 253941F0092B;
	Thu, 10 Dec 2026 14:41:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913696;
	bh=jJNFwfzFKIKZZzoT3+Gi0cLCPgcP73oPrxO5tl/uWCw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=b+mfMbPoRDkxzwFrK6C4e0TTDHN1kn6eu7EyFXuWfrbu4dhlJkHvkVkOPKD9OgF/8
	 4qVJuzeHDGKOJGgstAFqNp/JRVZQPbe9e54TEaH0e3wmysBHw8hSMIlyKmRq6kx+KD
	 PpimRUOK/D5Xy9UOwwWNiylGO3bs7Jmsg1UJU/hk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Michael S. Tsirkin" <mst@redhat.com>
Subject: [PATCH 6.18 588/588] Revert "vhost: split out-of-order used ring batches at every wrap"
Date: Thu, 10 Dec 2026 14:41:00 +0100
Message-ID: <20261210134046.757846671@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
@@ -3110,21 +3110,18 @@ static int vhost_add_used_n_ooo(struct v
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


