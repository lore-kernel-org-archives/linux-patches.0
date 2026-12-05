Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796483898;
	b=hUZAJWXprya16aMO/q1WczxQmOi4jlZhJ3ZNjv75TRnqDP550sPHWtMQn5/8qNApWFnJ
	 8B/h1kiqyAxO8SNReY8QJieRfR97n3bBNLdYkSuFZ1LN7hD+Zp0jIqY2nXLyLbO5YKAH+
	 BGJr5f75DAqAFQu2I351j0iqm6SysXr7UE5DVn+W9LpIf+owQ5N5XeIY0XDw5EycvwDVW
	 eyOZRD+rfMoWglC/SL5J5zo4D4MUMbmjj6BMcfp1f8GqNbNyg9Iv964ucYqXMTZA2rohl
	 bz08zNjUvsCkKxmA6IvJ5neF8ziMxq0ZJT3KeTbDZ1ssSSFGhEs4Y7PQH5hzmBWaiLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796483898;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=LCS284H4Jx5yNgqptqAIshAt/kylNyLF6035dW0QbO0=;
	b=0eQ0CyC6ptNw4QQ+86BuMzUjxK15p65f9kwvscNO3R9fVmLwZGoB6iyQDCDGjhQPKWx1
	 Hszsj5amPIzp5rKWrTQITz5qh0rb6peMUbiLqjUBAXrkflonsFDt6xoUuxOBXB3NRX04N
	 0YFSmljznyf+1zMIqD3Tfbsfv8uHsoHMtsLKwlkGbeArTYrF5HM13TFPxncORHfU05XEM
	 dTaUAjjBe5mpBbBSg7nzvXTMYa8PC8hGwGrTDxVGKF9JcMCQ8Qq38SDTpARkrLYELOeid
	 yasTIVQjBuC7GBaM5gxZRJT4tLuf0FPmBVxcis4dwVi4qPwljaEkproGJhbvC75+PfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z7u0Ypo7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAEDD606A322;
	Sat,  5 Dec 2026 15:18:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z7u0Ypo7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2AB91F0092B;
	Sat,  5 Dec 2026 15:18:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796483898;
	bh=LCS284H4Jx5yNgqptqAIshAt/kylNyLF6035dW0QbO0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Z7u0Ypo7ntd3EfG4vvGwE9298a4xQpKNGe/FbCBase+5ug9bG/5DpL0upXt/Q5ca8
	 TjmUqcLmRyx9TjEAJ2K8kf4GRBKLACuUZkqREnmP5RItm9dl/v/eKQqhg6s+i/cBEg
	 gAN/FFGyTduFGwQNnm6FZqAo7kNoxE/XYGq2+Q0JM7CFNVCRhDJy7rrnNUXzEmZq9O
	 zXGwa/+9SCeSIjgsR/QEJFOF/JzJb26s9x7REsMlvkQB1KZThONPwAHXomHG0Agsh7
	 /qHyB3vG3QxFLROPeF+WKeVeXztw1kr1OFTlCHKBnQrt89JdWlDdwAViKnCHC8Z9tw
	 +UQS2CHUTM/PQ==
From: Sasha Levin <sashal@kernel.org>
To: "Barry K. Nathan" <barryn@pobox.com>
Cc: Sasha Levin <sashal@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	stable@vger.kernel.org,
	patches@lists.linux.dev,
	Li Zhe <lizhe.67@bytedance.com>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>,
	Peter Xu <peterx@redhat.com>,
	Mike Rapoport <rppt@kernel.org>,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Subject: Re: [PATCH 6.1 1663/2857] mm/hugetlb: fix mremap deadlock when PMD sharing is possible
Date: Sat,  5 Dec 2026 10:18:13 -0500
Message-ID: <20261205151814.3255064-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <4abc87c6-7ed4-4519-ae86-29e9b393b85a@pobox.com>
References: <20261118150201.293410965@linuxfoundation.org> <20261118150301.203755895@linuxfoundation.org> <4abc87c6-7ed4-4519-ae86-29e9b393b85a@pobox.com>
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

On Fri, Dec 04, 2026 at 10:42:52AM -0800, Barry K. Nathan wrote:
> I tried testing 6.1.y on arm64 for the first time since 2024 and I got
> this compile error (with 6.1.194-rc1):
[...]
> It turns out that 6.1.193 also fails to build but 6.1.192 is OK. I
> bisected it and the culprit is the patch that I'm replying to now.

Alexander Sverdlin's stable-only fix "mm/mmu_notifier: convert
!CONFIG_MMU_NOTIFIER range_init stubs to inline" addresses this build
failure, and it is now queued for 6.1.194:

https://lore.kernel.org/stable/20261204131908.1140787-1-alexander.sverdlin@siemens.com/

Thanks for the report and the bisection.

-- 
Thanks,
Sasha
