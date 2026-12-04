Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388312;
	b=jeIEo471nFMVpaCeUv9q4LGAaCMuZ/R3WL8t6SmyDcK0VPQjpfSCBSP/eEFWzSlM3NbN
	 BXZZjh/cui8LRTSObYgJcIApSMzNa2ekYiaNw7yPZaTO6E0c3qiBvRK4Zs0wvZO7nYuax
	 G2GL3FEEeNXp6h0E3hokMG15ELcuVkqHukr/lhD2QEbi9nbfinJmNlkteUNjK06g+HyPV
	 ic7Z1YbTmGUDaIVgZAnhP8mXzgknwxGD0A/SjDfMqMC6cVQ+aGjNakB21/RFh8nn3Xkma
	 W7riFR1W+DIEBHwnNiwi+0P0mWb1KKVVbnih8Gh9E7854o4nWmFHpKq4ZofcKhZBaUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388312;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UsQGHVzecoSc+q2iFl5CwEq/5TT0Zv4gA5mR1ADEDt4=;
	b=3GBxRGI2DOy2GL1zA1DMBsGBTTGNRAC9tAv7zOp83y3n7QplacxbTUjVKrE633lt6XuX
	 FmDC3NT+aery5akNqhWPBsBi2G/uTGbdKKxkUPtDVnvrlPQgo4s8cZtHA35VUTL+6OtA3
	 6tIEVoFvcNhXuhLwx+2JnXofNzNC6g5PX7+xD8XgUAr/VC6D5+C7UL43k+a1Xid9Ee3bC
	 rXbij0s/mugRN1zvzzcxGhfLSzQsB6TNYlmLwZYaabCflIlRuqYidIkXH+sEpUZIqeS3D
	 /Drao3d0EwPyIjbVq1rKnFPfqYO37EjqAva3DLwN5y9iuX4jbAzIJ48S+lqhg0p5szw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=W0OB6NIU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FECC606A33A;
	Fri,  4 Dec 2026 12:45:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=W0OB6NIU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2314F1F000CE;
	Fri,  4 Dec 2026 12:45:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388312;
	bh=UsQGHVzecoSc+q2iFl5CwEq/5TT0Zv4gA5mR1ADEDt4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=W0OB6NIUhhiN27Rmw3q3KJX8l5gRFma8gqLWBf8ZjfqFJ5wydtf7KHx18NpIs+5Dw
	 9j4KLSIHGKgFI7BOZ2cYQkxP0xn7xKqvE4/Gw4hHk4q4KvZ2oniMHUHe3QmX/3Q/k4
	 M4AorsTob9wRsUTsA2vuDBR36sOI9Sr4xKnmTIKE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mikulas Patocka <mpatocka@redhat.com>
Subject: [PATCH 6.1 0566/1059] dm persistent data: dont ignore writeback errors
Date: Fri,  4 Dec 2026 19:01:37 +0900
Message-ID: <20261204100658.823965072@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Mikulas Patocka <mpatocka@redhat.com>

commit fa887f2ebee7aff97eb87b3365939616ade09774 upstream.

An error returned by ie_cache_writeback could be silently overwritten by
another successful ie_cache_writeback. This commit fixes disk_ll_commit,
so that it doesn't ignore the error and returns it immediatelly.

Signed-off-by: Mikulas Patocka <mpatocka@redhat.com>
Assisted-by: Claude:claude-opus-5
Cc: stable@vger.kernel.org
Fixes: 6b06dd5a9722 ("dm space map disk: cache a small number of index entries")
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/md/persistent-data/dm-space-map-common.c |    9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

--- a/drivers/md/persistent-data/dm-space-map-common.c
+++ b/drivers/md/persistent-data/dm-space-map-common.c
@@ -1190,17 +1190,20 @@ static dm_block_t disk_ll_max_entries(st
 
 static int disk_ll_commit(struct ll_disk *ll)
 {
-	int r = 0;
+	int r;
 	unsigned int i;
 
 	for (i = 0; i < IE_CACHE_SIZE; i++) {
 		struct ie_cache *iec = ll->ie_cache + i;
 
-		if (iec->valid && iec->dirty)
+		if (iec->valid && iec->dirty) {
 			r = ie_cache_writeback(ll, iec);
+			if (unlikely(r))
+				return r;
+		}
 	}
 
-	return r;
+	return 0;
 }
 
 int sm_ll_new_disk(struct ll_disk *ll, struct dm_transaction_manager *tm)


