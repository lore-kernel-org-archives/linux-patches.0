Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434858;
	b=ID4ccZGCjeMxEZqI6ox7Q5zvwkxTMWYkD9ttAscfSm1npJMUtybnyVUVyJnUhuD59e8n
	 Cbhv+dOfZ+KS3Zi/SPTWEIxC7v4O7n7qeTCr2YWXk0iQQy4Z91RUhoJip3yzE+fiSd3tb
	 z2Z4EF++NiVwsEjZMYMAlXznih+E11XTvKryGgPTj6oUH2wojlXqP4/wT/Xhdz2ifSqqF
	 WfIf3vXWLrf8f8+JP3nZ0mkFZrRrJPduxFTzAsfhEtxJcEOmVR++na1mS3hDfItDiKvaD
	 bQtt61Ozyj1+U50aZLcP9KI7YrtGK2E1O8YM+GPemFPtLTvb7PR0BpvuSoYvB647jTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434858;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cctcdiyHrZHFsNMxo73bZrVTaADvdWSlRdhJrgsOMks=;
	b=gPCBMjuvoV70SAtruDZZ7BuoD6FrYF6GRldzqx4i/HmDUp/GMeIB2Iykh+sncFRTUo6J
	 WOIkZ6bR2GbRQqfE+7YoaUwt3Cw+DA5SWysO8akMstB37vEWFlUxiOOTs8XuxJkVq1MPw
	 PiTvncti/CEosmqkdaqY+WGglzV02LMWYtIai8PEoPFcPSVSQWybBghuQPFyOFUE4GtYH
	 b4uPMQfyqDly9TYxtVeh/xw8p4T9b4Tt+h7ZQR6yfCso1hetzriehDtl7S7BiNRQQqZFj
	 YgpJA887kGRnHRwPzlwSuRATAKagM3McHc/7v20LToIgSqh2AnbWIvIovGmm1TczgpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aGy97eKa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08FDB606A31D;
	Wed, 16 Dec 2026 15:27:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aGy97eKa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BC301F00936;
	Wed, 16 Dec 2026 15:27:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434857;
	bh=cctcdiyHrZHFsNMxo73bZrVTaADvdWSlRdhJrgsOMks=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aGy97eKaDNYd2HFm1ePSAIg/zHyt75ULqZK/R7JP8Cu1COYMaBWik2ftHV4GvwnLS
	 cnHQkmNgTWBNJluBJ2Jx9OLdxYZWrFxZxefOHG/q0DFQ4c4CwHxy5TVnK6Bs7pDQZg
	 JEFDho1lgQdBrude24Ivl3WzlGY+7LdjwOF0vM0o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Carlos Llamas <cmllamas@google.com>
Subject: [PATCH 7.3 0456/1124] rust_binder: treat ESRCH as BR_DEAD_REPLY instead of BR_FAILED_REPLY
Date: Wed, 16 Dec 2026 15:43:17 +0100
Message-ID: <20261216145353.874521901@linuxfoundation.org>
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

commit 861ecc8c78417e3104f3206f1bed82bf461cf591 upstream.

When sending a message concurrently with it exiting, the transaction may
fail with ESRCH if the timing is right. Since this is delivered to
userspace as BR_FAILED_REPLY, userspace thinks that something went wrong
with the transaction, but actually the target process just died. This
usually leads to the sender aborting.

Cc: stable <stable@kernel.org>
Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
Signed-off-by: Alice Ryhl <aliceryhl@google.com>
Acked-by: Carlos Llamas <cmllamas@google.com>
Link: https://patch.msgid.link/20261118-binder-esrch-is-dead-v1-1-a45bb951fd14@google.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/android/binder/error.rs |    6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

--- a/drivers/android/binder/error.rs
+++ b/drivers/android/binder/error.rs
@@ -47,8 +47,12 @@ impl BinderError {
 /// should be stored as the thread's extended error when given to userspace.
 impl From<Error> for BinderError {
     fn from(source: Error) -> Self {
+        let reply = match source {
+            ESRCH => BR_DEAD_REPLY,
+            _ => BR_FAILED_REPLY,
+        };
         Self {
-            reply: BR_FAILED_REPLY,
+            reply,
             source: Some(source),
         }
     }


