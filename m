Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434766;
	b=UoHuIKhcoTSUiqtv+k2rfwfnWid1+WwlYlRHa76wJ6PFPLTsvgZdOSTQXXnLvM9qQvsl
	 1Emygi112j+OUNb9/sCda7dQQ7DMuk1cuYh0GSJiINsw+nTgi3gpYkSnCpqMzBs7j3X+F
	 XJKIhxBp2PNJ7ApuLSZr7DogfMvlo4WqDu6e5oQQUZ6PhM4i5ARAHTO3OOvX9nNTVdNp8
	 6KK77MVKbvGbkvSuc4kUREKiuhrj/sY9TaDMDzubcgWkhj77y6vFJ9WULdraf77wZpph6
	 Zu0320jkfBSf2pkUGuQYAkmYR20P34u7XqWrsKCLuARaY6LIzPgw8zDtdjDpZICsAMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434766;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=L+Drio1i+e3Hk/q7KjLb/HCfzugm8pca11Tl+tiU9BI=;
	b=aFZ1AQVgTVtMOrkNBIigCrgzc3JGV3kkU0LDA+uglWhhLVYTjumV6iLAVSesXlnFuYas
	 PjFX6WFeXQrTEg6pFRXjUIlQnzry08CL+t2ZXYGTpewlPnoGykX9zjhlSdQmBYeUhi7Qx
	 EbSKbml8mNAiK9OlGcYDI6HvxWvyel9lFd99XEZ0g1E8k7yfaXfEN4mQyamycPx5CoYDd
	 rdtbvfoJ56w5698URZBQV7147Q+Tw8UkjoKH7+qCBqit6KO9lW/8nr0gEBWN3iQxjEveT
	 wDyWAMI8gbUk+7ZiakLeYUD4+ozHFzpRLk5ynFKTmUtGU5iSdWqu3QRpml9OV0qyP7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CBQZQajY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2340F606A31D;
	Wed, 16 Dec 2026 15:26:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CBQZQajY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 705101F00936;
	Wed, 16 Dec 2026 15:26:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434766;
	bh=L+Drio1i+e3Hk/q7KjLb/HCfzugm8pca11Tl+tiU9BI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CBQZQajYDm7EDIa354mLOhhB5e09WR1RrfkdexU3NDfB9eAw30hI1O4ABQW2mlLXx
	 jo5OxEyECALCcTO1/zBiL2PKAziwg6H8csujKP6Gf8eA8rOTC2teqtVIs2fl/wmrX2
	 eZ3lHLIDluIoRAznu0/tAdZ+ztV0F8Pb8RilZTU8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alice Ryhl <aliceryhl@google.com>
Subject: [PATCH 7.3 0462/1124] rust_binder: reject transaction sizes exceeding usize::MAX
Date: Wed, 16 Dec 2026 15:43:23 +0100
Message-ID: <20261216145354.035169001@linuxfoundation.org>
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

From: Alice Ryhl <aliceryhl@google.com>

commit c66120d823fc0d39e54e4191704fb18236422730 upstream.

On 32-bit kernels, casting `data_size`, `offsets_size`, and
`buffers_size` from u64 to usize when reading transaction metadata
silently truncates values exceeding `usize::MAX` instead of failing as
on 64-bit kernels. Note that C Binder also silently truncated these
u64 sizes to size_t on 32-bit kernels.

Thus, saturate values exceeding `usize::MAX` to `usize::MAX`, which
`copy_transaction_data()` rejects with `EINVAL`.

Cc: stable@vger.kernel.org
Fixes: 5326a18e3e64 ("rust_binder: introduce TransactionInfo")
Signed-off-by: Alice Ryhl <aliceryhl@google.com>
Link: https://patch.msgid.link/20261126-binder-32bit-fixes-v1-3-22fc21baf6f8@google.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/android/binder/thread.rs |    8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

--- a/drivers/android/binder/thread.rs
+++ b/drivers/android/binder/thread.rs
@@ -1282,10 +1282,12 @@ impl Thread {
         info.code = td.transaction_data.code;
         info.flags = TransactionFlags::from_bits(td.transaction_data.flags);
         info.data_ptr = UserPtr::from_addr(trd_data_ptr.buffer as usize);
-        info.data_size = td.transaction_data.data_size as usize;
+        // Saturate sizes exceeding `usize::MAX` to `usize::MAX`, which is
+        // guaranteed to be rejected as `EINVAL` in `copy_transaction_data`.
+        info.data_size = usize::try_from(td.transaction_data.data_size).unwrap_or(usize::MAX);
         info.offsets_ptr = UserPtr::from_addr(trd_data_ptr.offsets as usize);
-        info.offsets_size = td.transaction_data.offsets_size as usize;
-        info.buffers_size = td.buffers_size as usize;
+        info.offsets_size = usize::try_from(td.transaction_data.offsets_size).unwrap_or(usize::MAX);
+        info.buffers_size = usize::try_from(td.buffers_size).unwrap_or(usize::MAX);
         // SAFETY: Above `read` call initializes all bytes, so this union read is ok.
         info.target_handle = unsafe { td.transaction_data.target.handle };
 


