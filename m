Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438700;
	b=FarCt/HS7tqMcq1pZiMUDNs2csvyCot5ltCKLw5BhiiUklYqpXonm/sXnhbvlL4pOEwW
	 TQFXkevKNbNSjqrJ61KmxSXDVfOrcMwb2HPKoZXgA/v1J/ygTxB68TN+7ZpRG8L/gDTVx
	 rnkIm+BTTenWvASJ3rn0mBjTzse5MS6GL8u63AkDZmaYEoQUg1YruoUj39EgjUJXYWE8S
	 aiP5aR7YS6nEWv9cD8redzF/5Fw9sEV7eN4otQSoARGjOmvFsKV4aIYlfUkZXJPVmhs5/
	 F1+qY3pext/nM2inSUL1CfXMzmZccM2L4uI91WBiAbj8Q2BV8mHOgjpW+YPZGvDs8ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438700;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AKswzHPCtE8Hp81JaSyx+DtwbI7SlLeaIbYO8hIHeC4=;
	b=3r1/tFNnf08IR8C4Wi66T43MxX5IQ4cZ8YAYQR9u4qcBdr+MGzF3/3YmTTFW7/vhnsSK
	 7ZMcaAo1XjASsD6Zlzq6+znYwWRSZA4mV4/zXjyZkcwMAIx7BnEIIICUx40IwGl8Dpxaw
	 0bOevescpwurfS4X4E3v9LLtqqXLsFJMRs2w+jhidBf3GiP2XPtyYkPDSCYEWwGg8biCU
	 XmY25TJxDDLU+T9u48uSdkblQZcNgW2ih5efPz/vgtklRkluuj77QM/mQXy7XDRLyW656
	 KlR42X6obBXsZ8SGj1zOuAK75OqqEHhBWmjgqErKYRCd5wWciMo10eM6nklfdeVJ1hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dUk2tWmn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 969CD606A31D;
	Wed, 16 Dec 2026 16:31:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dUk2tWmn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE1691F01568;
	Wed, 16 Dec 2026 16:31:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438700;
	bh=AKswzHPCtE8Hp81JaSyx+DtwbI7SlLeaIbYO8hIHeC4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dUk2tWmnqcsNkJ0aL9JVSwO1VFDImYrWr3WUprpvVbv99CzPRbJhbofG02ks6TIMJ
	 a1g3nqwGQhTwzkvSUtVJ6bzb8/yT3xBa+BBiDkmSSxbSjFsBxMFXv9RWR2MSjFC03A
	 RCtNeJSDZ7JsAb1ebmVBrcqXLWBwtfbDIYxGJkec=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Carlos Llamas <cmllamas@google.com>
Subject: [PATCH 6.18 398/986] rust_binder: report EINVAL for unknown handles
Date: Wed, 16 Dec 2026 15:44:17 +0100
Message-ID: <20261216145338.716515522@linuxfoundation.org>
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

commit 7187db20e64b4413f1faba73d81fb3963a4ebea5 upstream.

Currently unknown handles are reported as ENOENT, which userspace
doesn't treat as a fatal error. However, providing the wrong handle is a
fatal API violation, and indicates UAF in the userspace process.

Thus, change it to EINVAL to match C Binder and make userspace treat it
as a fatal error.

Cc: stable <stable@kernel.org>
Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
Signed-off-by: Alice Ryhl <aliceryhl@google.com>
Acked-by: Carlos Llamas <cmllamas@google.com>
Link: https://patch.msgid.link/20261118-binder-unknown-einval-v1-1-ef4ece277b26@google.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/android/binder/process.rs |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/android/binder/process.rs
+++ b/drivers/android/binder/process.rs
@@ -889,7 +889,7 @@ impl Process {
             .lock()
             .by_handle
             .get_mut(&handle)
-            .ok_or(ENOENT)?
+            .ok_or(EINVAL)?
             .node_ref()
             .clone(strong)
     }


