Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385620;
	b=DPFCL3TohLuZAhjP6yEvD8KuOH2smcpMOP3aChVnluvYHFd95jx8lw/61+ZMmFAhTVxO
	 B7qMQlMG2YTrrmQwm45yueFxa7mScFAsXNYGGkFtaQSd5jF6iW/9RQZ1dXv4QK1sb5WoH
	 DXpnfEXXsLtjC9fNSqjWflKUAMu2xpPp/rrH+1MmcfyilpoIQHS2KHxu01O3UHcjXv3iP
	 rbbt3Bsz6K7Ik649vyI9OwgU7PISfWSK6eE9DC9s7QVW+pMWA4ZeT277Ka+53LZVsn08J
	 M5iA6bLLMlSff683Lmw7kjIYyGqTZvhiHWY+ZKu77wMmdQk+XQNlCF1aY21Qj323W8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385620;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OMIVVnkBTxSVcgQHHLX5jbLfkdclxCnKbBLz402E0W4=;
	b=ZrsTeJ8ErCxPhqXVacHV+YU8CVJG3R31c9HsaJgR7BE2rpz8e4XLLl5Lu6wYH47D7Vwz
	 3XMxXzXHfx2y4WMp/g5XmjYEjKImDKhN9Nikx43L/3WkI/3ZvF6XX5mzEtoVAGY7IwWaG
	 SppavgXbM+Q9FAL0Lj9jVODv+AF8XaCKZGFRZcrSXidGCnBHzngIO1VNOh3nVZN5F1fEP
	 f6NAwDs9+hyJsOBI3iXdvhZxq3gXKAqMIovRXuaZnfDpuKB7HnSDZ8HPny8cO3fDDxbsC
	 Oprs+4HpBCu1hPAXL/DfUtjzX84TzPYgiqZjpGI64Gx36+Z6w8wds+jt410O7KvBnvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qo74Fz9R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0467606A333;
	Fri,  4 Dec 2026 12:00:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qo74Fz9R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42FC41F000CE;
	Fri,  4 Dec 2026 12:00:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385620;
	bh=OMIVVnkBTxSVcgQHHLX5jbLfkdclxCnKbBLz402E0W4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qo74Fz9RS7c6QhLS4WJ6CjsOPv9xfuW6bQpA1Qik9R7godsv0DX8JR1c6rsAt7Pmk
	 B58SXK6rwgV7Yswz3Er08tTgWPv1zRSroQzyKy+pgfuqNjiql5TBw51RID7Mh3iWpe
	 FZGgIuErq3lFIkAgYOcvGZDEwkf0+Kao8ZUD+l6o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mikulas Patocka <mpatocka@redhat.com>
Subject: [PATCH 6.6 0622/1167] dm-thin: fix leak if __set_snapshot_details fails
Date: Fri,  4 Dec 2026 19:00:49 +0900
Message-ID: <20261204100718.268560703@linuxfoundation.org>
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

commit dfb95816cf6f2f2660af2ec64c65dc204c60b5e7 upstream.

If __set_snapshot_details fails, the variable td is leaked - this
prevents any other snapshot with the same id from being created.

Fix this by removing it from the list and freeing it.

Signed-off-by: Mikulas Patocka <mpatocka@redhat.com>
Assisted-by: Claude:claude-opus-5
Cc: stable@vger.kernel.org
Fixes: 991d9fa02da0 ("dm: add thin provisioning target")
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/md/dm-thin-metadata.c |    5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

--- a/drivers/md/dm-thin-metadata.c
+++ b/drivers/md/dm-thin-metadata.c
@@ -1225,10 +1225,13 @@ static int __create_snap(struct dm_pool_
 	__close_device(td);
 
 	if (r)
-		goto bad;
+		goto bad2;
 
 	return 0;
 
+bad2:
+	list_del(&td->list);
+	kfree(td);
 bad:
 	dm_btree_remove(&pmd->tl_info, pmd->root, &key, &pmd->root);
 	dm_btree_remove(&pmd->details_info, pmd->details_root,


