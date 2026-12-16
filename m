Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434757;
	b=AEQXi/pj+CIKn0ryuCXscfHXmBgXOBh6FXcFBjPHK9BKocUIylTpuhSsfJDOfsoy5c8z
	 Mn51shlE/SZCIm6pPn6syB8m3Fhc0gYpWlUb1YXUUlOX1bTwRAzLlsftZUK+lMHfB9QrP
	 UkaQyREaKASlpUoR9syz8ZH6T4w+nMMpYm2A32rcMsUd9QOSPHxEcCrYJcVU8aFk0QlG7
	 miCh4+Aci6/N7p1BQEmBE7lnzF7Cj8MicSA2IzSi/GBkVLKTS4+flh9jKALmQZrZOtRWH
	 k3LvFIWdPN67+EykaL5/1aEsNztsprPxpfVfmE9XZ8G4Fh/U+ryVNmXWxHb9jkvZoig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434757;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FEGX1Z6H7VSilOXhwNZzcnEQ1D8GhAeQYF4UXQJeVa8=;
	b=E1eE5x3IosUam76gvh7puQStbc1uQm0fhcuPOghvOTukOk6iM/3quHaceL0q0xdHCLPq
	 g1wwhaRHwypg5V6fxtq72AvgbfNvg5kRJtep71KMs1kbn5rZ+Sd9oh4yqhTALsiFwz7JS
	 87rMiVFEbwpzQyFBURK9VYuWi/VT13wPjDsIYMxd3FcbYzmzepKhIskh+snVsC5hzJgka
	 0y2asQ4KICoxxpZJwQiGSCb+2iUjWSJJdch4Vg6dEm3WZGCSuMU5chKdrRozAa4tj0Xhm
	 2eOn893kUPwJpjYav4+JRd3lNMxECmrBaEZDVIqWwhHMFoE94Su/uJMeJlzHqWV8gmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KLzBAIxO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B586E606A326;
	Wed, 16 Dec 2026 15:25:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KLzBAIxO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 170EE1F01567;
	Wed, 16 Dec 2026 15:25:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434757;
	bh=FEGX1Z6H7VSilOXhwNZzcnEQ1D8GhAeQYF4UXQJeVa8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KLzBAIxOp5m2ZaNmpOW9vxUyY2oYa6TkfyhUfRgDsiOHmAgJ41AUx/yrgpJWNhYfH
	 CfqNtLYkulvjmtpC0c8Lfgcm+7JoPc9PaN6HZ/HannrymQopY7y8D9cZt05L0RQfZS
	 kYS0VFlXpz+DSIExx7J9OgnSB12Y6kTCGWkz8TP0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	stable <stable@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>
Subject: [PATCH 7.3 0459/1124] rust_binder: validate handle in get_node_info_from_ref()
Date: Wed, 16 Dec 2026 15:43:20 +0100
Message-ID: <20261216145353.952536602@linuxfoundation.org>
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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/android/binder/process.rs |    6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

--- a/drivers/android/binder/process.rs
+++ b/drivers/android/binder/process.rs
@@ -1239,8 +1239,12 @@ impl Process {
 
         {
             let mut node_refs = self.node_refs.lock();
-            let node_info = node_refs.by_handle.get_mut(&out.handle).ok_or(ENOENT)?;
+            let node_info = node_refs.by_handle.get_mut(&out.handle).ok_or(EINVAL)?;
             let node_ref = node_info.node_ref();
+            if node_ref.get_count().0 == 0 {
+                binder_debug!(UserError, "tried to use weak ref as strong ref");
+                return Err(EINVAL);
+            }
             let owner_inner = node_ref.node.owner.inner.lock();
             node_ref.node.populate_counts(&mut out, &owner_inner);
         }


