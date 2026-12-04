Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387337;
	b=Ytrewh26ZXDXDjkX8F2TfA0+ycz2qWjep52awMkPog0U1bbcQ22hHCVsabl27Eer522d
	 nIQQefWup9Qhu4A4dcPYLLG3Na8TrC1IxmLpjYQ7IM1Ktxfiz07Tdh1Bf2igSi5++KhPZ
	 rDXQXcIxxdZrsXdP66pd0Af7rLSc2SjR3Dpyt1lVa2DC7dcV5oNnSXDHrEU/mUbTtZYhg
	 Kivt19E52+d4uPvTIedeOHkeROvPh/BSv3egMj7y29YcrgY3ir3kubs9eGOE3U2tULlbe
	 FIu/V37wDG4/t3T2IgioGPvdcSvbWkaBkkLIfpr98J+qtBpMjJXV8zAsu0fsm6/f4WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387337;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5tJGdRqYsRtdvo+YtsmgtWcFrV5tQPdzWPPUn3hAnsk=;
	b=btUx6XVvbBk+llX9n19BDekIloT7jzZ1IaX1aOP75B+d35WnGh39i7TGsvAUqGmJ6EeV
	 Vfm/NS1qfdY7irA7nsaKehfDq6H7Pyirld0zFTQZ3L9o5Y7be7iZLmRYtvf60MMu27EId
	 /VEvl6KYzk2I401KsyDjxGAAjifaRAAidI1YJGRpoCVnHxefDdNKm3AZb2ptNAzpUDT4K
	 gBPJmiYOfTjvblhlfpjBrBjdIXNB6n4EwFYOAKy3amYojtLGJJin6wbdBLfWsQujy9Nit
	 Hjy0EgM4Nd1Ppn6v5xjijO5kDqD1hde+StjiQ5gdR6M2EfC6iU9+TuIzLxGcvr6H2gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wgN80E+f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F439606A32C;
	Fri,  4 Dec 2026 12:28:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wgN80E+f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07D361F00933;
	Fri,  4 Dec 2026 12:28:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387337;
	bh=5tJGdRqYsRtdvo+YtsmgtWcFrV5tQPdzWPPUn3hAnsk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wgN80E+fVmx9544MvAKnljlwUPdY8fidKh7UH2jGkng+nz4k5wTgQntfD49gvgojt
	 0zT9T1UxZvahrrrg49UPNeootqp1E6Zyv5yHbgAH5DeUxZeeof3Nj2waKsXHfBKrwr
	 Fug4VapRZIziJ9wripXjVECoLH+PooAz84UEr+IE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Manuel Ebner <manuelebnerli@mailbox.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0204/1059] docs, kprobes: Fix bracket
Date: Fri,  4 Dec 2026 18:55:35 +0900
Message-ID: <20261204100649.564718454@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Manuel Ebner <manuelebnerli@mailbox.org>

[ Upstream commit b91a5c16996d089cd07ceaf33b5a621cb94c2c2f ]

Remove needless ')'

Link: https://lore.kernel.org/all/20261112085511.690900-2-manuelebnerli@mailbox.org/

Fixes: a1dac767622c ("kprobes.txt: standardize document format")
Signed-off-by: Manuel Ebner <manuelebnerli@mailbox.org>
Acked-by: Randy Dunlap <rdunlap@infradead.org>
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 Documentation/trace/kprobes.rst | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/trace/kprobes.rst b/Documentation/trace/kprobes.rst
index fc7ce76eab655..7f61c2dc56913 100644
--- a/Documentation/trace/kprobes.rst
+++ b/Documentation/trace/kprobes.rst
@@ -31,7 +31,7 @@ can trap at almost any kernel code address [1]_, specifying a handler
 routine to be invoked when the breakpoint is hit.
 
 .. [1] some parts of the kernel code can not be trapped, see
-       :ref:`kprobes_blacklist`)
+       :ref:`kprobes_blacklist`
 
 There are currently two types of probes: kprobes, and kretprobes
 (also called return probes).  A kprobe can be inserted on virtually
-- 
2.53.0



