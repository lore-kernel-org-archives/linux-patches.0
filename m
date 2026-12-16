Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434860;
	b=Lts3/caOtuvZlAcrcoqJPm6OxiTgERYdmxtaq7SpBh6b0xyNyKliIg2SKwbMeXiY45QP
	 OKIkd9REAO/BuxQJIBCTBXXSVT2L+J9N+QeK0v28grAL9EngCvu84A9kGD+45NYa36zfi
	 H88KEsrwE4c3R/UrwO+XZ1qsuC1CWJBtNu+5bpAA8R6eWzeWuLAP4dykNzBrkf78SBY0H
	 qikj0cNu5RA/1MZOiSjCPwrQQAmZTSOge+QMI512Zi3/iQN3vchE0syQbodghEZCACl/4
	 A0veJlzNMliYnKMGsJUO9TyGZfAzu/LMajt021jmXFoMx6qdCyNeAbSjcOR9E1dsXcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434860;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AL5DnbAPU6DL4ULts9V6RQwLPgirs8DpLd/sYkBuV/k=;
	b=sqPdHRgTqI6TVBe2xXlh0WwheWJVc2rg4BWe7TNdctJ6PLhIVMaaJ2ttiYhBGl+m0Rc/
	 5wvoj7ktZdihruCetyafbFiy707VW6lEBtXfk1xlik/k8n8qD60TaIXy3ljzaPmWhL8mg
	 kppAUozaJwVzGxtir//zZZtTowNgrMafxA4dlnXxU5HoN1/QT05m+0XaABIEPuMBZg8/K
	 zGv265242jfnNfXrpGUN0iEICcXX7NYrawZ1S0scdqT65+DOfisOoAFC2K/ys7ulUh9sY
	 jCnCijHyN00h5W6zWSKcsxFjwVJHiWUPotDZgytTYhN72nwZAt+bRe3WCgIM/b/ZeYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="BfL2/lDe";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9E93606A31D;
	Wed, 16 Dec 2026 15:27:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BfL2/lDe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B7751F00936;
	Wed, 16 Dec 2026 15:27:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434860;
	bh=AL5DnbAPU6DL4ULts9V6RQwLPgirs8DpLd/sYkBuV/k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BfL2/lDeiNm/cQwYdanrVSEpEV1rZk0rgQkPEXsWRYvVyKdLLQQO5zaij4+3YKhRs
	 IF7zhj6HI+pfwfkyy+9SuxptJLA7MMMY9AxCY0B11kIRDJwB0W8MsivAP5CArdpW/i
	 skHdJ6CoJ+KdMFVSmjrSlD/7uK8bKHBuIXT/95Hs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Carlos Llamas <cmllamas@google.com>
Subject: [PATCH 7.3 0457/1124] rust_binder: report EINVAL for unknown handles
Date: Wed, 16 Dec 2026 15:43:18 +0100
Message-ID: <20261216145353.901538653@linuxfoundation.org>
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
@@ -945,7 +945,7 @@ impl Process {
             .lock()
             .by_handle
             .get_mut(&handle)
-            .ok_or(ENOENT)?
+            .ok_or(EINVAL)?
             .node_ref()
             .clone(strong)
     }


