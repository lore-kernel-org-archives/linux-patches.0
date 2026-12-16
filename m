Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443330;
	b=u8DCp/a19y5ifqpGv9DzvzX/eUD3PpfPwuioupsPj2sHQMx8zdexoyA6M8mOBSZ/bfV6
	 VBDC1zBLlRydqke7D9yj0qofZPRVwsXGk1LIbcx3H9f/f6nIc3I6gbPP+KnaU4/xgyPXn
	 PwY64IN4SL2XdYLfjMibBQ75ExfEOY7BQDTSph0HcZ7ZL6mN71LV/I/qR04EJ3xL1YnSY
	 rndox9xedNg92LjPFAYu4ZxqLwBOS1pmBP/g0cqzn5ThzxgKNVC2qIacL5FayNqGOqK/7
	 4JDRxx5qO6rNpgSFQhbIUGAn26Xj7kss1jOrFdCUGGJoDHAMdzkY5+ZBUshVH9dVyKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443330;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dU5aJxQJkj6NGlnEnxg4T3jvb6ByCp/ueuMj/EuO/Bo=;
	b=jPanrMmBsAKiav6W8sjGwAEpXn/+1CWluQqkqe5dwTAXK6xf72MevwSwnj2MOPqupCyt
	 8sjRLyCKohJu+9ldz4rrBr+KGt7yLKQV3tTU/rRmxu77RSOxF2SogPNe40GciqluI8Cz2
	 39Hh8EvcM/sZiSiPbniD3yB9/c40R+VQQw/Dzz9nxiqBuqe7ONaHELjlViG/0rVKwkdLe
	 uK0fLsD0K7saJqOYJSbBxdBy5JC0hP16ploIVhF30YwYqZd7Sc6YPtnZl04sP9qfe8GE3
	 YnoeT3WS5NWnrZCW37qvEgU0F5JWmq4Ze7jN2gWBPwZ4wz00VFVItTCgMnuD39kt7bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QioKSFsn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EE87606A31D;
	Wed, 16 Dec 2026 17:48:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QioKSFsn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3685E1F00936;
	Wed, 16 Dec 2026 17:48:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443330;
	bh=dU5aJxQJkj6NGlnEnxg4T3jvb6ByCp/ueuMj/EuO/Bo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QioKSFsnK4NQaS8/MLCPzf9K7Ca0zUPAWSx1Z5AHvQxCwfWxOtqO85XwabvmZJx8f
	 3YGYyqzbLYUOlGXAXK/6r8ajkZtQJZSVMnsdsc8ChYL+Fj7Z/G2Q7oyKhr1ly0TCds
	 ZfXjVyfxRLzundUnL4H50I2Gnlocb4hQobM7xoRc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kalesh Singh <kaleshsingh@google.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	SJ Park <sj@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Kees Cook <kees@kernel.org>,
	Christopher Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	android-mm@google.com,
	"Gustavo A. R. Silva" <gustavo@embeddedor.com>
Subject: [PATCH 6.6 347/631] mm: swap: make swap_header badpages a flexible array
Date: Wed, 16 Dec 2026 15:48:43 +0100
Message-ID: <20261216145303.325075100@linuxfoundation.org>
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

From: Kalesh Singh <kaleshsingh@google.com>

commit ef6d4a0d79c2841c397f4b60c8a49916a3356044 upstream.

The swap header declares its list of bad pages as a one-element array,
even though the list can fill the rest of the header page.  Since the
kernel is built with -fstrict-flex-arrays=3, the compiler takes that size
literally, so with UBSAN bounds checking, swapon() of a swap area with two
or more bad pages reports an out-of-bounds access:

  UBSAN: array-index-out-of-bounds in mm/swapfile.c:3674:26
  index 1 is out of range for type '__u32[1]' (aka 'unsigned int[1]')

Kernels that trap on UBSAN reports and panic on oops, such as Android GKI
kernels, crash instead.

Declare the list as a flexible array. The layout of the swap header
does not change.

Link: https://patch.msgid.link/20261120061750.2973004-1-kaleshsingh@google.com
Fixes: df8fc4e934c1 ("kbuild: Enable -fstrict-flex-arrays=3")
Signed-off-by: Kalesh Singh <kaleshsingh@google.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: SJ Park <sj@kernel.org>
Reviewed-by: Gustavo A. R. Silva <gustavoars@kernel.org>
Cc: Kees Cook <kees@kernel.org>
Cc: Christopher Li <chrisl@kernel.org>
Cc: Kairui Song <kasong@tencent.com>
Cc: Kemeng Shi <shikemeng@huaweicloud.com>
Cc: Nhat Pham <nphamcs@gmail.com>
Cc: Baoquan He <baoquan.he@linux.dev>
Cc: Barry Song <baohua@kernel.org>
Cc: Youngjun Park <youngjun.park@lge.com>
Cc: <android-mm@google.com>
Cc: "Gustavo A. R. Silva" <gustavo@embeddedor.com>
Cc: <stable@vger.kernel.org> # 6.6.y, 6.12.y, 6.18.y
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

 include/linux/swap.h |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
---
 include/linux/swap.h |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/include/linux/swap.h
+++ b/include/linux/swap.h
@@ -144,7 +144,7 @@ union swap_header {
 		unsigned char	sws_uuid[16];
 		unsigned char	sws_volume[16];
 		__u32		padding[117];
-		__u32		badpages[1];
+		__u32		badpages[];
 	} info;
 };
 


