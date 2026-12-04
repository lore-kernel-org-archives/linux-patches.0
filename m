Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388394;
	b=Wu6zc3ufurQJrDUHHvzf9sOJUKl93nfLV0PLPC4vRx1AiFIr/mWuX9Xi9vOe1qlzGAX+
	 kcvEE9VMOV9/ntFT3leGeIRFlfy61QPAhwcA7uuGn7VYwdgJo3eYPw5XWmS2GX4VhWGrk
	 /qledtMyyXOhZ5MAZOVI3NoD7sv+bNhPzQL4SEFkWnjhuqx5MxfotHioyTy81HpUSZGtd
	 gbJ367W+PTo8vvAO5Hk6JPxF60K6omYsU3XtMgtfv+VMD7kmdukM6ISZcH9mSnH+Lw1qS
	 wE5qd6IcJmIWuJHlTNFNpU6CcVpLkFKr1zmDnIaZu/Focl8RGS+780XAoJtjsHCdRIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388394;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=S//vxuszqH+8eeSBxUOhWCbyLzcvP3p7l2z00voerBQ=;
	b=A48s/rS2/6M54jN52DGGOxuo5LebxnsE7CQ3Ha3m0Z4HvLxy+nlAM+VVuAxWok/jloB1
	 vh0IxS/zQZ2BSDqpqlA+5QRabyUfdicyXZU1UfO7JGG6huTdJ/tmS4G27JADN3mHzyy//
	 JbwTIFOwJTzI8OUFv8zf0GG4Qx8V5zUcAbPYm0O61MI72JzgYIy38h+MFCgsgQ8cUtHh3
	 ZzBvda8tEy8ey8bbjw68ttC6WZuZHg3bos/OCMCW+jbL1IvbSA18HtHwam/WfTMsncKp7
	 hzVnJCluiwgiq5jWWJDdqPm2Pn1aeTakJRWUk1to/U3eljYyrQQUCg1YzKS1lYU2O9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dUpc0GU6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8291B606A322;
	Fri,  4 Dec 2026 12:46:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dUpc0GU6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E13E1F000C2;
	Fri,  4 Dec 2026 12:46:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388394;
	bh=S//vxuszqH+8eeSBxUOhWCbyLzcvP3p7l2z00voerBQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dUpc0GU68/zdT49CJVxiONdbnzDcaU2D6NlZTQbpC0wb8n9TXLHQYODWkBX6Lo303
	 b+ok1TtK4lCu04Q4zbf9nWiWnaDrzjsBeo3E8Ap5X1LuZMdgqGb9FqvkJDP78URt9S
	 VD27gvXZnQnejqRHrLa6jV3x8I30jXoGog13h3wQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>,
	YuanZhe Liu <25031212351@stu.xidian.edu.cn>,
	Alan Stern <stern@rowland.harvard.edu>
Subject: [PATCH 6.1 0596/1059] usb: usbtest: prevent divide by zero in simple_io() with zero length
Date: Fri,  4 Dec 2026 19:02:07 +0900
Message-ID: <20261204100659.573625515@linuxfoundation.org>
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

From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>

commit fdaca138694111153f96c7d76877734b9dbf0e01 upstream.

A divide error oops was observed in simple_io():

	usbtest 1-1:1.0: TEST 3:  write/1 0..0 bytes 16307 times
	Oops: divide error: 0000 [#1] SMP KASAN
	RIP: 0010:simple_io+0x2c4/0x540 drivers/usb/misc/usbtest.c:497

The variable-length tests (test 3 and test 4) compute the next URB
size with "len %= max", where max is the original
urb->transfer_buffer_length. However, when a zero-length transfer is
requested (param->length == 0), simple_alloc_urb() still returns a valid
URB with transfer_buffer_length set to 0. On the first vary update,
"len %= max" divides by zero and the kernel oopses.

Commit 564e69893c63 ("USB: usbtest: prevent a divide by zero bug") added
the equivalent zero check to alloc_sglist(), which covers the
scatterlist tests (test 7/8), but the single-URB variable-length path in
simple_io() was left unprotected.

Fix this by returning -EINVAL early from simple_io() when vary is
requested but max is zero, so the divide by zero never occurs.
Zero-length transfers without vary remain valid for the other callers of
simple_io().

Cc: stable <stable@kernel.org>
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
Reviewed-by: Alan Stern <stern@rowland.harvard.edu>
Link: https://patch.msgid.link/20261016072750.34256-1-25031212351@stu.xidian.edu.cn
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/misc/usbtest.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/drivers/usb/misc/usbtest.c
+++ b/drivers/usb/misc/usbtest.c
@@ -466,6 +466,9 @@ static int simple_io(
 	int			retval = 0;
 	unsigned long		expire;
 
+	if (vary && !max)
+		return -EINVAL;
+
 	urb->context = &completion;
 	while (retval == 0 && iterations-- > 0) {
 		init_completion(&completion);


