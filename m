Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386567;
	b=oQ4s4ufZjhn10x5xUh1NgIW0g0onLfCktOzPQcCcZGVqaKViTHDBzD3DcROz3pdd4iQ6
	 QwQxI3+stANP9vjTkf/8yQPMFofQR/L7nCIG3/Nn5lhMzGi3BqGIeSzpaPVQ/8xf/A2m6
	 +lMzN7juU2ahPufyTJeLCwG+2seGDZJo3qfruT9vkIBT2SuEzcuvjkzNTnl8NPrll3gSa
	 InqXRROsVhViSpY/RkaMvAH/3rHuWEa6eUUW+DJdH0h5cr3SiBW6fBS5yzEQHoapxxqlk
	 mhTruJqlBHUKKxnjnP9EOwCwoJenRDGzTaKeUwyAxyulOvQjU7YwQs5q6mvmaOf1JVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386567;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tWyYk/mHDvKffGOZWAoh8MEo3HmteP8st0zL1qebzOE=;
	b=n902PChQpojSKv3c6SJ1fQtCeqliZDu84lESx088WSpToQLp9xmGlKLJwjUY4E0hxriQ
	 S6m9+N5WruMXJ2VpGh3RmEqfrFVu7H86T3ZmYp+Mtmp8ii2tP9Z6fwA9UYMGr6WJn6a60
	 BvQ8uKHj9yrPwXWyK2jSX8JDRzex1JJaHH342dE/iArlr2CNuo47XmXQGSUjrZm8V6zu+
	 59K2nSg6dDpop3jCobrRYhEEAgUKJjbfYXvUKxDVcpN70VTRZBiARt1SyCFDAakhMZfn+
	 rCXNMdPbMZKsFllI+kpLbXGLUIe/Ihfb85rYAw/9pKIo+TSaUHAL2jGaFypAUbGNS8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="T/6WckcI";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C588A606A322;
	Fri,  4 Dec 2026 12:16:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=T/6WckcI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 418611F000C2;
	Fri,  4 Dec 2026 12:16:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386567;
	bh=tWyYk/mHDvKffGOZWAoh8MEo3HmteP8st0zL1qebzOE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=T/6WckcIAgemQXA9PPxhNjtQqd4zkLAtGO+r4H85UjDtHCpjyZzFkJs1e4YRWzGNV
	 uXizCCprz4wdWUoiATGwoScMvhx/17rPEApMDInYo+9mC4AjALJx2FJsa7NJzPlY0f
	 EpNa3yne5fS3+kLLxqeiirQu7ouuwxcpg3cxTcZA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Joas Antonio dos Santos <joasantonio108@gmail.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Subject: [PATCH 6.6 1017/1167] Bluetooth: hci_qca: clear qca_memdump when discarding dump packets
Date: Fri,  4 Dec 2026 19:07:24 +0900
Message-ID: <20261204100728.698100993@linuxfoundation.org>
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

From: Joas Antonio dos Santos <joasantonio108@gmail.com>

commit 45a25a1bfd267d9e420119a48e5291d7882395df upstream.

qca_controller_memdump() frees qca_memdump when a memdump packet with a
non-zero sequence number arrives while QCA_MEMDUMP_COLLECTION is not
set, but leaves qca->qca_memdump pointing at the freed object.

The next run of the work reads the stale pointer into its local
variable, skips the allocation and uses the freed memory.  Another
packet with a non-zero sequence number frees it a second time, and a
packet with sequence number 0 writes ram_dump_size, current_seq_no and
received_dump into it.

The original code cleared the pointer here; the assignment was dropped
when the condition was changed to test QCA_MEMDUMP_COLLECTION.  All
other places that free the structure clear the pointer.

A controller that sends two memdump events without a leading sequence
number 0 can trigger a use-after-free or double free of a kmalloc
object.

Found by LLM-assisted source review.

Fixes: 06d3fdfcdf5c ("Bluetooth: hci_qca: Add qcom devcoredump support")
Cc: stable@vger.kernel.org
Signed-off-by: Joas Antonio dos Santos <joasantonio108@gmail.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/bluetooth/hci_qca.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/bluetooth/hci_qca.c
+++ b/drivers/bluetooth/hci_qca.c
@@ -1114,6 +1114,7 @@ static void qca_controller_memdump(struc
 		if (!test_bit(QCA_MEMDUMP_COLLECTION, &qca->flags)) {
 			bt_dev_err(hu->hdev, "QCA: Discarding other packets");
 			kfree(qca_memdump);
+			qca->qca_memdump = NULL;
 			kfree_skb(skb);
 			mutex_unlock(&qca->hci_memdump_lock);
 			return;


