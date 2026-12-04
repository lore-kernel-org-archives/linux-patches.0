Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385583;
	b=R0VpawvgtzmplyE/PrSimAscc7YLBeB0eTRZenTwn1DjWjhJCDaj0nuJaIP7XxzlqiCa
	 rXyiPNNasw3SbZhNbGyHq++oK5PiYutJ0P+OiiBZ2Zzs5RNTJ42VBgM9JPxUBio1Ur0+I
	 Fd6wOh+OZ4Fl3SIEHH4l5rYXFwIe35M4KNRQeJ+MpouR2qlL3Hw1yUWxuB+DFzYG6wEG2
	 6PwEQs3KEuKDfOXcgkLM7XGE4HW1oVlAV71aFjtoPw65NyPwbtMz5z+pFSfxfhVvcFO9o
	 boVqNM9lCfIvlc/5Vv1wcjqkmqo6557hI8iZ967iYvZu0IuPR6YHT5waRvlj2bpsB7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385583;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9IWn9O62yUdl1yf+zO9JO8F8kSP76dCIkzyCNr2KUwY=;
	b=xmeorEPNkMFiQbYfgiPZbi6IYuWpFgNvjx27v+XJN4wRqBawpd2T3rhTbgLN8AHz2fA6
	 iqDGIyhq2HlEm9qf7HIQRzRju/RZqq02rGe481NK9zMEpdu8ttq32soZ6DSr/tl8cvaMu
	 QCGjrJbbbOFhwY1ShB+dGtcJLH7/fs/DyS97VflN5DkA+SLOvKYE+rYf+6HAqkohCiWpn
	 13dJHnZwkcKqvUQkZGMhMbLQ6zZnV3+2lGOXMUxc+9mANSjqsSwexme1MO+zARyNSA6oo
	 dQHXeC8tpz32smQUXSirEfgNCeFfnf5ID3jYMFxIpX+RfZjm7x7+XcSkM84uebwySrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lGteeius;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36F96606A322;
	Fri,  4 Dec 2026 11:59:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lGteeius
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BF921F00897;
	Fri,  4 Dec 2026 11:59:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385582;
	bh=9IWn9O62yUdl1yf+zO9JO8F8kSP76dCIkzyCNr2KUwY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lGteeiuslq75znsPyZymwPEDcNkz0HQNYdSubLgZHmAkozE2VpId1YwMS94v2hJOc
	 eNPZ+lHiFBK5EQ/cv34D8Iq03098zB+O2HymOUbhhMCMsc+E1QevMpHxXQzvh9zThe
	 4y0ObFL6u/t9xRldcP+vsezz1oGT4QNlmMdg6GHg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mikulas Patocka <mpatocka@redhat.com>
Subject: [PATCH 6.6 0608/1167] dm persistent data: test return value of node_copy
Date: Fri,  4 Dec 2026 19:00:35 +0900
Message-ID: <20261204100717.900328874@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Mikulas Patocka <mpatocka@redhat.com>

commit 624d146d97c5fbe7200ef4b2dd5350ecf57d6b79 upstream.

There were 3 places where the return value of node_copy was not tested.

Signed-off-by: Mikulas Patocka <mpatocka@redhat.com>
Assisted-by: Claude:claude-opus-5
Cc: stable@vger.kernel.org
Fixes: c671ffa55d8b ("dm btree remove: change a bunch of BUG_ON() calls to proper errors")
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/md/persistent-data/dm-btree-remove.c |   13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

--- a/drivers/md/persistent-data/dm-btree-remove.c
+++ b/drivers/md/persistent-data/dm-btree-remove.c
@@ -253,7 +253,9 @@ static int __rebalance2(struct dm_btree_
 		/*
 		 * Merge
 		 */
-		node_copy(left, right, -nr_right);
+		ret = node_copy(left, right, -nr_right);
+		if (unlikely(ret))
+			return ret;
 		left->header.nr_entries = cpu_to_le32(nr_left + nr_right);
 		delete_at(parent, r->index);
 
@@ -315,13 +317,16 @@ static int delete_center_node(struct dm_
 {
 	uint32_t max_entries = le32_to_cpu(left->header.max_entries);
 	unsigned int shift = min(max_entries - nr_left, nr_center);
+	int ret;
 
 	if (nr_left + shift > max_entries) {
 		DMERR("node shift out of bounds");
 		return -EINVAL;
 	}
 
-	node_copy(left, center, -shift);
+	ret = node_copy(left, center, -shift);
+	if (unlikely(ret))
+		return ret;
 	left->header.nr_entries = cpu_to_le32(nr_left + shift);
 
 	if (shift != nr_center) {
@@ -333,7 +338,9 @@ static int delete_center_node(struct dm_
 		}
 
 		node_shift(right, shift);
-		node_copy(center, right, shift);
+		ret = node_copy(center, right, shift);
+		if (unlikely(ret))
+			return ret;
 		right->header.nr_entries = cpu_to_le32(nr_right + shift);
 	}
 	*key_ptr(parent, r->index) = right->keys[0];


