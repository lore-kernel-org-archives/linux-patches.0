Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500997;
	b=BvF3/yAiTqGVpu16XU2/WLyVM0c+uQrin0WFHVlgoW+Uvd9iqmXLKcBjvSC2ayzv0sDh
	 rh5Z5KyIJGCz5pQGLQgsiNKuU8bigs0DAeu3mDFYwOyW8+f3WROTWm0rTXzZdUo4e6Eug
	 atK8GRdkU8UFLSrVIajNZA067rS5bZSf1GhqSnDBynIdlv4gPOnhVeNHogF53Bodq0mDz
	 ll/eJKbqzdQ9hE5r3uZuZyWuMpRBLEQP45zlP24wpSWXuUutnMTpXgFg2efCJem/JxaRc
	 5YLYTFwOniC6Tz/jkCRzSCYl26muWGX+nrakzDwfYXiIs1QhM3KbnxcFP9ZynBZa+7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500997;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=v5GPE19yRLU2mODEjuRBoZkWc63LcNVQFdJ26A6rKXM=;
	b=tgPkNrpG9w/H/jPt37Ce4xW7suN4rADwNMc1wQmdIfOVgIjDp6d13H67AlY718VXM8sT
	 g1A1rjVaaOZjZ5bmdeTi32UGvbn/DzQBB/Wd+mPZaF3Bo8MOllKOxafBAwDiTbrMFySe7
	 XbEioAjmqbpa3+cboVGIEaKOLVDr1zPaYIxwLtqKljDqusqivjPdQeeBv9ddkjyO7yk4m
	 UB7bCf7X/Yxwdu6rHPf2rj3B6NCj2kUc6tDAe0cSI2li3VZrcwuGqfMvBjaJZPtvbpx6U
	 us1jVLi41tyyztJi+L9DnY7eUUbU0EXXLAyBxcZejIth6so/BnbjEbfbhL65cV4yPfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JdjAH6XC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BE02606A32C;
	Thu, 17 Dec 2026 09:49:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JdjAH6XC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 443101F01564;
	Thu, 17 Dec 2026 09:49:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797500997;
	bh=v5GPE19yRLU2mODEjuRBoZkWc63LcNVQFdJ26A6rKXM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JdjAH6XC2iiKmJYuXr9H1ChNlIvaRPsbwIlVhBrE4FOwqnWpA3N/lpnSbMMbPZZi5
	 trwYXI9fBfPb4zIfa9DvKCld9KeLyEQGzGW6QstwAvGBW8ljBFJWRnFnK2dR5K7689
	 CTciEmjIG87QLoEDKBNUOXsoEJlkscQ0PCt4GIYWA6BCJmDG4FmMKEB/WEDeyOC1Kt
	 DnnDAyQaGDm+J/57c9lFWW0K2BOZKl9OUiXL9HV0t76yRP2ptRid2RgLs6BeMzUGru
	 0D2TlfdGOoScxfvxmClcdwTJBYrObWGmQRzqaM8zBokRTv6/5OfqBgrZeBzUNVgfo/
	 abLxAqC7OfxaA==
From: Miguel Ojeda <ojeda@kernel.org>
To: gregkh@linuxfoundation.org
Cc: aliceryhl@google.com,
	patches@lists.linux.dev,
	sashiko-bot@kernel.org,
	stable@kernel.org,
	stable@vger.kernel.org,
	=?UTF-8?q?Arve=20Hj=C3=B8nnev=C3=A5g?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	Carlos Llamas <cmllamas@google.com>,
	Miguel Ojeda <ojeda@kernel.org>
Subject: [PATCH 6.18.y] rust_binder: validate handle in get_node_info_from_ref()
Date: Thu, 17 Dec 2026 10:49:40 +0100
Message-ID: <20261217094940.33227-1-ojeda@kernel.org>
In-Reply-To: <20261216145338.759917526@linuxfoundation.org>
References: <20261216145338.759917526@linuxfoundation.org>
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

From: Alice Ryhl <aliceryhl@google.com>

commit f19e5829337a6fe5a7628581c70318997d82360d upstream.

When servicing BINDER_GET_NODE_INFO_FOR_REF, get_node_info_from_ref()
returns ENOENT for unknown handles and succeeds on handles that only
hold a weak reference. This diverges from C Binder, which requires a
strong reference and returns EINVAL in both cases. Thus, return EINVAL
for unknown or weak-only handles in get_node_info_from_ref().

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-756a00e6-8404-4b56-badf-e15ba0bd93a3
Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
Cc: stable <stable@kernel.org>
Signed-off-by: Alice Ryhl <aliceryhl@google.com>
Link: https://patch.msgid.link/20261126-binder-node-info-ref-v1-1-efbc97174846@google.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
[ Replaced `binder_debug!` with `pr_warn!` since 6.18.y does not have
  mainline commit 2847d9ab088b ("rust_binder: Add dynamic debug logging
  mask"). - Miguel ]
Signed-off-by: Miguel Ojeda <ojeda@kernel.org>
---
This is meant to replace the one in 6.18.69-rc1.

 drivers/android/binder/process.rs | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/android/binder/process.rs b/drivers/android/binder/process.rs
index 7e2e8427c5fa..b2e6c75bbdaa 100644
--- a/drivers/android/binder/process.rs
+++ b/drivers/android/binder/process.rs
@@ -1169,8 +1169,12 @@ fn get_node_info_from_ref(&self, data: UserSlice) -> Result {

         {
             let mut node_refs = self.node_refs.lock();
-            let node_info = node_refs.by_handle.get_mut(&out.handle).ok_or(ENOENT)?;
+            let node_info = node_refs.by_handle.get_mut(&out.handle).ok_or(EINVAL)?;
             let node_ref = node_info.node_ref();
+            if node_ref.get_count().0 == 0 {
+                pr_warn!("tried to use weak ref as strong ref\n");
+                return Err(EINVAL);
+            }
             let owner_inner = node_ref.node.owner.inner.lock();
             node_ref.node.populate_counts(&mut out, &owner_inner);
         }
--
2.56.1
