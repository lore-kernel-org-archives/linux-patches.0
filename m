Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438697;
	b=hIs/3rR9ct1tMC3nQ7kkFwCa5zF0aZ8YOM8llAaU1dxj9lVDuFl6nXTxjV4xsZWyWie4
	 B+g/fbObM0zZNE65gxs5gt7hsrgZkGJ1e7ly8dWOQE9phojdc2g7gnEA8V16x0yTNphHl
	 HlixzbhaH847YTl46mW70hge3xOYHuHvOehYbZfZk4vI5hHRRQ5UJiKwrSCtVAUWbJtWM
	 WLNkNebCbFDnnRlA9vuVHnIHpKuJuCO4r7vQHIifDlcXClPXUZGAhO1w2viin+z8IobAq
	 5rQeDz64D7URsdSooymjVxj4o+jSQWJnWHas58btATree06aZvf/A2GbamyIzH8v1hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438697;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2PjN3LhdUyllEC+3HvuRp5Wc7LgmlhLUb0Nkg3R6ZMk=;
	b=vi7pT4NeK/C4SDJqkZugTE40KjBHOjSu6UvcgoBFILqZPafmSKOU1g9cwKXBWJCSp+8D
	 uJjR7VKKA+k7PHLsjcVh03/i2LY4t/OBez6cq3EAu5+YZeaF5gPZFSc5VfEbVyEJQgxnp
	 2VraoNbwZDd865oxipD3pl9cc8/qosq+89O1okb4buO5O9dzMHeR5InGiK8du+KDWXa9G
	 IeV+jFnqAW7snsqY+Bzzc0inex58HC7Jx2cs6BnwDhfg1DCeh21YycOL9DBVPwvj0jy6z
	 mb+6xbAcfW2Zed5KMs4yZ7HpKH9Vvjv5wyZGMNgKBBFpUPhMwJ9l0/uPFXK145AKc+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=i+bjYwq7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D72FB606A32D;
	Wed, 16 Dec 2026 16:31:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=i+bjYwq7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36E951F00936;
	Wed, 16 Dec 2026 16:31:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438697;
	bh=2PjN3LhdUyllEC+3HvuRp5Wc7LgmlhLUb0Nkg3R6ZMk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=i+bjYwq7a342h44RpoZLpIG1A24dup26hBLvTf8JSKCbnc8UsSYyi2WzFuMS1qR1F
	 A8PnHTnixNbMf9Kx6sBHmL246MPRKBtUmP7vqGTaR8en6MEse93sdYDVj2TdCefNzl
	 a1kWIrvU3hpTZB1kXYJryfMm5rfKcqa9+sady6Vc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Carlos Llamas <cmllamas@google.com>
Subject: [PATCH 6.18 397/986] rust_binder: treat ESRCH as BR_DEAD_REPLY instead of BR_FAILED_REPLY
Date: Wed, 16 Dec 2026 15:44:16 +0100
Message-ID: <20261216145338.693590480@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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
@@ -46,8 +46,12 @@ impl BinderError {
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


