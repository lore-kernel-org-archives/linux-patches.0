Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445577;
	b=qN7l7zX5j4lHlK2WelbvBXKD2mQKXvMtrWmd9QvirgGQ+I4MBMr3pX2HJ+s3lwef2Ep2
	 GeYZ8Wwf05DhHtHyvRvOfMx7kz5NwUc8pOmDx4byLvoL86P5cCCbAvBM7tAIEZPQr1+Aq
	 ZgR8EnCZplZMmQigRWaStFlWJQkkJG44Qfs93g5YIulIphwg844kMYywa7+gf+L1Pm7nH
	 ubpzJJdOyWjO4TcGz/STG2TmN4sHhT98z47re27Z9IroytEATW6n06MWcGOQVdv0Y4Lfo
	 3jI/UHX4hxaXQ7eW6koSdeT85tqrslet+pRR7EYWzuIdIOp1f2OV/pfXUIpi+Dh1ZCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445577;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7RArwgfuMM5DRk8w5a5BE31MsbwkB5Q1GT/1uNJwgG4=;
	b=lgfgK3ngRu5EYBIh+WWzHPzlb8ADigD+R5QHHGJN0D9sAtPFgc3+06/JvfDp0RY+qHn+
	 nGHSUnUCoWAZdDxsruTYPCh7/FOMdB4htzD8S/whIG6bPhB7QGJ0tlkAFZwiOXNsY+8A9
	 JD2FrEoXyBw38r4j24PXuZ3KJBMaDGHBIJ2faEAr+tJNFFPxI9SoAChCzQy1j2W4Aj3Xx
	 4CGRxGJRg5j+bSn8uC7XpKcJpRvaBUZd1DGw7ufIxRuzmoSZJJxabCog5wwNhqiwktXcP
	 BRuS2kmYZgQTZ7kBDRHafvAyEi5zYdut6Rubxw9+Rd6aXOT2E5cPicKgZLHhpd3jfTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UrIXm1Hj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6886606A31D;
	Wed, 16 Dec 2026 18:26:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UrIXm1Hj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47CA71F00936;
	Wed, 16 Dec 2026 18:26:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445576;
	bh=7RArwgfuMM5DRk8w5a5BE31MsbwkB5Q1GT/1uNJwgG4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UrIXm1Hj7Lf05MfKY/7h1d0Wb6NAW5U0jlJDG0urbST0KJJbfrgW/V76tm8dgzt1c
	 ryJn/zmLnjVYzfJrNsFmsOUWUx5SY/rGqaAwPGcSN3eIV0Q4GzetECO00Ujnky4J2u
	 XrjcCq0jOUyx15kPLN8b93gDAopbR+kpA1TUqXLs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Changyul Lee <lcy8047@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.1 493/540] memstick: core: Remove the host ID after device_del()
Date: Wed, 16 Dec 2026 15:52:30 +0100
Message-ID: <20261216145259.843129953@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

From: Changyul Lee <lcy8047@gmail.com>

commit ff5b4dee2ef3622c3fe6ad0286923458343a7a7b upstream.

memstick_remove_host() removes the host ID from memstick_host_idr
before device_del() removes the "memstick<N>" device. A host added in
between, for example by another card reader being probed, can get the
same ID, and its device_add() fails:

  sysfs: cannot create duplicate filename '/class/memstick_host/memstick0'

Remove the ID after device_del(), as the error path of
memstick_add_host() already does.

Fixes: baf8532a147d ("memstick: initial commit for Sony MemoryStick support")
Cc: stable@vger.kernel.org
Signed-off-by: Changyul Lee <lcy8047@gmail.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/memstick/core/memstick.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/memstick/core/memstick.c
+++ b/drivers/memstick/core/memstick.c
@@ -556,10 +556,10 @@ void memstick_remove_host(struct memstic
 	host->set_param(host, MEMSTICK_POWER, MEMSTICK_POWER_OFF);
 	mutex_unlock(&host->lock);
 
+	device_del(&host->dev);
 	spin_lock(&memstick_host_lock);
 	idr_remove(&memstick_host_idr, host->id);
 	spin_unlock(&memstick_host_lock);
-	device_del(&host->dev);
 }
 EXPORT_SYMBOL(memstick_remove_host);
 


