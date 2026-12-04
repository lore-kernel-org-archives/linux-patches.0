Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383869;
	b=YaS7kaBQa55OKEeHcDVlMukHPZW3KCUrJbwyTiC8GImMl+oJjdGJyI6030wFzZ3Qw7jz
	 Gmfp8AWK7jR7QXtQ7yPRGsnR0G5Y2hHJOa4a+dtzrWYoXJT5zsKUkM4mU5BeVWhhVnXvf
	 nnLN3lLzflynjC9ULv5FShCHq659XvGKO8Irps1bA7UnUQnhk9f7Ik40FlOkdMsiU4dgl
	 Wkoqyk2dThqzlMyzZ1oDIATnRnourL2iYjugXC+k7PJF45SSFsKse/aYnnnUeZCEE2bEU
	 AXiG1aUrrau2EcZ961tecUOnWDNpNztl7/xxXxBD4LjGvFd2PJ6Kv+WlE86elKx7qgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383869;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BI8IS0WG+LNPkvAGF61m3Gb0s4ThB0bwe0Xfq7kQSCs=;
	b=mCuP2ltqXSLMPZJIm4YzuKGa7oOqCLRgGlJZ3FKWszJFTdZk/JGzOh2Czig9Q10p7Xks
	 C1+q/taDAd6xtmfsxGltiBrieBGQjxoaBXB7d3sh1mPDboIM2J1yxJpCVtIXncA5sSf4z
	 KJ3bzGxozgcs0oq+ECbcg8AKPYBfDXLHuZrrgSlzN4CYSZdu8NqUVEc9CGKybmdxLvvji
	 4UZ8znfaZFXNKd5HE7MHHhOhl2VqDfDYCVCdPZacSVO7QvRwjmN+3TUfvBrPJYIcOsitI
	 m8Mi6cNCzS68FFENrlFfGgXMzV+roFo2ClPxoo+KOF4pU07aDmHXqglf/xSUSde4pxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JPzXaBC7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDB77606A32D;
	Fri,  4 Dec 2026 11:31:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JPzXaBC7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38E581F000C2;
	Fri,  4 Dec 2026 11:31:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383868;
	bh=BI8IS0WG+LNPkvAGF61m3Gb0s4ThB0bwe0Xfq7kQSCs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JPzXaBC7EeC/3ihTk8tq2iGzA+KuJVnzqjfI1aIimiqgOTgSXS7ofwhjctazpRLwY
	 /ymzxnDvjcj2pSU63AJHBenuka3jc8RbRCAm6FB6xaBaZ9aQhc38mpdsGFe+BXQB6S
	 FMjwBUzMzYNcUgusIDURhCrfmpyWWld4jKKBVo3E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Liu Chao <liuc63@xiaopeng.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.12 401/555] Input: goodix - reject a bak_ref length that cannot hold the checksum
Date: Fri,  4 Dec 2026 19:07:24 +0900
Message-ID: <20261204100624.876273896@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

From: Liu Chao <liuc63@xiaopeng.com>

commit b3249e446d47c65dc09611705ad4d0a7587405ac upstream.

driver_num and sensor_num are taken from the touchscreen config.  A
config with driver_num 1 and sensor_num 0 yields a bak_ref length of
0, for which devm_kzalloc() returns ZERO_SIZE_PTR.  That pointer
passes the !ts->bak_ref check and the subsequent
ts->bak_ref[ts->bak_ref_len - 1] = 1 writes before the allocation.

Reject a length that leaves no room for the trailing checksum before
allocating, and skip saving a bak_ref that was never allocated.
Without the second check a rejected length leaves bak_ref NULL while
bak_ref_len still holds the bogus value, and goodix_save_bak_ref()
then writes through the same index on suspend.

Fixes: 09182ed20c04 ("Input: goodix - add support for controllers without flash")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Link: https://patch.msgid.link/20261106075129.3106093-1-liuc63@xiaopeng.com
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/input/touchscreen/goodix_fwupload.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

--- a/drivers/input/touchscreen/goodix_fwupload.c
+++ b/drivers/input/touchscreen/goodix_fwupload.c
@@ -280,6 +280,8 @@ static int goodix_prepare_bak_ref(struct
 		driver_num, sensor_num, have_key);
 
 	ts->bak_ref_len = (driver_num * (sensor_num - 2) + 2) * 2;
+	if (ts->bak_ref_len < 2)
+		return -EINVAL;
 
 	ts->bak_ref = devm_kzalloc(&ts->client->dev,
 				   ts->bak_ref_len, GFP_KERNEL);
@@ -408,7 +410,7 @@ void goodix_save_bak_ref(struct goodix_t
 	int error;
 	u8 val;
 
-	if (!ts->firmware_name)
+	if (!ts->firmware_name || !ts->bak_ref)
 		return;
 
 	error = goodix_i2c_read(ts->client, GOODIX_REG_STATUS, &val, 1);


