Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869870;
	b=gxiF0dC2HKWNWHxC+BfuXJhNUavgXX6JYcNRp7YmxLkeMjeymvHjOdyu+W5DCs4kcFuF
	 gv4Nnxo55GXkorNXmxBpK08wodyJ297R+lHcAlCGi+a5QvEah+1D3XmUkBiFZwcIAVg6y
	 bACk2tcABbXfVyWG2NL7Wfph9GaLCM6c6Y+fhc9CIwG2ttNrCYR8KfZJZFO1QacbiPzXh
	 tbY6flDZ4FnMcNoFlKxmll7eLwTmvYKv/8WbvlsnvA2Do9XVuGCalfmejSOEsj6RlUOIz
	 uyQcQl9051785i5/gIb2evEt3nR4AwkctvE9EpJ4Ezx+ouQtfTgbvquWCSubbKGuuaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869870;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1eVbzafcxXebyP/IjsTI4xDYjM95hi817Gk9isUkak4=;
	b=l1QSHKU/lt8HOh1CCClbkecGy5lUDopM1TIvRUSRFaPSi7LLN71hHeaqJ/ajfcbnpnml
	 0Nh1P/nENN1jTz4JhT+RyQTu/falDyUSFDX09rB/uEbiT3A1G37DLXF1tkBOg8BYOURuk
	 oFEn5p5LwtEULJq8IXKINl6xUYQ52GL/4xAojM5w+RmQJ35JzJ/eusbiwjYb+JmbOXaHw
	 HAyqXtwQFQDSDmjIFY+3Z4T3kobVDde3wkx80Ec84r+7BTjQJBTsG923rpcx1eWtQdxxb
	 mUUdM7TSS16NXr5Vk2Y9cwBUCnrH0diZvBOAa6YoWYDx8rKcWZSAkhcEQPNboZL7HyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VgW5M4yt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E361C606A31A;
	Mon, 21 Dec 2026 16:17:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VgW5M4yt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 525921F000D9;
	Mon, 21 Dec 2026 16:17:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869869;
	bh=1eVbzafcxXebyP/IjsTI4xDYjM95hi817Gk9isUkak4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VgW5M4ytqB1liltwXYwIyTL1++3hl+pbROWlCCOLsvbx53nO9e02lYqv7gtOnzk3l
	 yp/bvA8eF1mUg7UGRQankk9KYbNF5oiISJe8NGhVCNyQ6wOJXw2wf95Qcz34WJZEDE
	 W35dm+7F2BjRH/rPsIMvAw7MOyQlDwYQABGmOYU8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dan Carpenter <dan@pereq.eu>,
	Marc Zyngier <maz@kernel.org>
Subject: [PATCH 6.18 208/336] KVM: arm64: Fix fault reporting when the walk configuration is invalid
Date: Mon, 21 Dec 2026 16:52:29 +0100
Message-ID: <20261221155108.210638008@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Marc Zyngier <maz@kernel.org>

commit 2382d7e472c1a354e7f893707850dbc351ad6350 upstream.

In all cases where the parameters defining a walk are invalid, the
reported fault is at level 0, and just 0. The start level is never used.

Fix the nonsense introduced by dabf9f73fed86 ("KVM: arm64: Report faults
from S1 walk setup at the expected start level") and stick to 0.

Reported-by: Dan Carpenter <dan@pereq.eu>
Link: https://lore.kernel.org/r/awk7z5-ZlzQDqfcz@stanley.mountain
Fixes: dabf9f73fed86 ("KVM: arm64: Report faults from S1 walk setup at the expected start level")
Signed-off-by: Marc Zyngier <maz@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/arm64/kvm/at.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/arch/arm64/kvm/at.c
+++ b/arch/arm64/kvm/at.c
@@ -347,8 +347,8 @@ addrsz:
 	return -EFAULT;
 
 transfault:
-	/* Translation Fault on start level */
-	fail_s1_walk(wr, ESR_ELx_FSC_FAULT_L(wi->sl), false);
+	/* Translation Fault on level 0 */
+	fail_s1_walk(wr, ESR_ELx_FSC_FAULT_L(0), false);
 	return -EFAULT;
 }
 


