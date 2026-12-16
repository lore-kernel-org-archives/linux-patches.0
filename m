Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443929;
	b=y+118IItM6YTSYOe9YlUWWhwcgwcXtK4Cza+xv21ctuvpx4kv8N4bv0b/tZ4eryqkAnt
	 CmKwC2vguCMOvz8Be2xbAjTYIqGkhsja6pqkMEF+U1SOvRFT9ap7jaq72lAigaOp3jGft
	 FGnm1J/hsK7E5jqSrzG8hanva8U/6n5Sd2aKsW+s4UBqkVwy5M1B9+R907Tvce0btiZN2
	 WKSRx6Dn1prr4YZGaTtKHXr7clG3zXGukkFFuE+mI0TwGF9rO9VTfBlDiGyvf5rfUk07f
	 41/ImoUSd7Ki7Jzw3llCzPJBLLIa1YczXPPpSZl2HPp1nlSQnzDzKxaxrBoR5T7X1iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443929;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZEuogzk6DBSrItn2tncw9m7sNRJRg6g1c+wM1phhhwY=;
	b=IBcVP85JChit5k29rwdX73Wqazlw9RDcKw9ZtawZexE3EE/UuFHFKeZEzC5Th0saLvMv
	 EhJV+AU4tJGJXCT/K4H9kY0+GHcyxRtSizvem1f1mmUrSvvs0uoKHF7RrajN6TTc6zzcz
	 YcHW0bOKyrRio5D4ymaUtadrIynYNEVGlHnjDunH4gNLlYGoqXY7iG169IV5x9G6mpgqw
	 mmFyIiw6q3cgM43v72yXqd+4HU3kXYq44kV/6T5En4ycghmM81HPayl2z5ePI3ZhKvtA3
	 wYfRWz1ymZdBm55qdyo6gCrNRJCyGDFt/BSisCeJYDd1zBkIPmZVxl/NLPMtLHhHNKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Axxu6NNc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9BBD606A33C;
	Wed, 16 Dec 2026 17:58:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Axxu6NNc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 210441F0156B;
	Wed, 16 Dec 2026 17:58:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443929;
	bh=ZEuogzk6DBSrItn2tncw9m7sNRJRg6g1c+wM1phhhwY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Axxu6NNcw99az56nYrfVngnS8VM00CCCmJ7Z6L3gmyBcPtCdasSfOYkJL8O2FmjkA
	 Y6aKslbC3PnRxe8IXFxMZozj43ReiD/JV1Civze8N3W6bPh8lgwQxAxaN7nC95/p8J
	 zMAYPCoJlYxcxgbvb5E7jG+fkzyo2XNviHMlNd6o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Changyul Lee <lcy8047@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.6 560/631] memstick: core: Remove the host ID after device_del()
Date: Wed, 16 Dec 2026 15:52:16 +0100
Message-ID: <20261216145309.095337907@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
 


