Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438611;
	b=nVyWRxExHpi3A9qk4ceig9Thdd72oGQgTpA5DPrwo/Y8JumBx0VTzxx0HqJvsH5hD2qs
	 +MUEUE1T4wglBINGxXvyKWn6EYA2EUw3iYC1Je0h5B82cvwLWuM0ofNwQ6mlw/lk2Bznm
	 TjXJKLAVauCZazPS8l3kmRCvT4EK5WqDxT8vxab9xLcqWw5OPVWZKOuCOedt3xiuNxIBm
	 AMtk8T8U++499Ezn94KMyhqm/EttVRFu1wfXjTQXf9NXa1E8itR5g69KAi4MIrC9QDoa/
	 vc3gZ72Se1I8M95qD1ABw+709SDBRTIWX7UuCvkALOQCGgXbVzIIMxw3FuOJ0OnJ9dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438611;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0u4HxyQD4WBp0L5BCELeGe2PsTia3XGBFmWGNYiM5/s=;
	b=WaLjRkm50cAMQlv2NlLwH+lU/Jm07LBJ/v1CxTObd/PE8pZVewM+ZMd9Kxb/NsBIdd9a
	 HmPSlZjR30iB42qbMfTRERK1++PzC5cosKSyjNJfGakDiVphGU+9bKRF3fSmbfi7xJ4o4
	 mh6S4ynlTyNtC+Ck7mT0PdD25PP4tVQHLE2F982/DDewJEoZ/vfp05IRZhFxwpSPDM+S/
	 XJBieundLyw0Ekl8rMfNRePg1kg2uP3zPaGoekazSd2c9ZOHBIBDckkbmT8ovPnS5et07
	 N7h4N/k4bxbGQmY/hEf5RsRHhj3zwT4HOvwS7hyv0Y/50mrWPmYcxtm8ghZl4NjOfRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jQdfNqYF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1964C606A32E;
	Wed, 16 Dec 2026 16:30:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jQdfNqYF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7147C1F00936;
	Wed, 16 Dec 2026 16:30:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438610;
	bh=0u4HxyQD4WBp0L5BCELeGe2PsTia3XGBFmWGNYiM5/s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jQdfNqYFkc1Oc36x31Nh1NQ96oUKSlKcnMhBsE76W0IJ5HufMhmDr4sKyaZVySUL4
	 sZ5UsDamTKzbPlVJ2vEpdSI7KpMEVRFWHbp28D/VCY3k3tWc4Dx7yYN7/QaMj9m3RU
	 zsuqpSffZ82+GY03qM5m1BBSNNl72Iza5c39Zko0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Oleksandr Natalenko <oleksandr@natalenko.name>,
	Andrew Morton <akpm@linux-foundation.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Youngjun Park <youngjun.park@lge.com>,
	Rafael Aquini <aquini@redhat.com>,
	Christopher Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>
Subject: [PATCH 6.18 405/986] mm/swapfile: really fix integer overflow in swap_show() and swapon()
Date: Wed, 16 Dec 2026 15:44:24 +0100
Message-ID: <20261216145338.873161142@linuxfoundation.org>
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

From: Oleksandr Natalenko <oleksandr@natalenko.name>

commit 190936e7a5da594ffcc3bee75eabb586a3866443 upstream.

One of the enterprise customers uses 6 TiB of swap, and the values
reported in /proc/swaps as well as in dmesg are still not correct.

Cast si->pages to long explicitly so that the bitshift in K() doesn't
truncate the value to 32 bits.

Also do the same in swapon() for the same reason.

Link: https://patch.msgid.link/20261118112610.122799-1-oleksandr@natalenko.name
Fixes: 642929a2ded0 ("mm/swapfile: fix an integer overflow in swap_show()")
Signed-off-by: Oleksandr Natalenko <oleksandr@natalenko.name>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Nhat Pham <nphamcs@gmail.com>
Reviewed-by: Youngjun Park <youngjun.park@lge.com>
Cc: Rafael Aquini <aquini@redhat.com>
Cc: Christopher Li <chrisl@kernel.org>
Cc: Kairui Song <kasong@tencent.com>
Cc: Kemeng Shi <shikemeng@huaweicloud.com>
Cc: Baoquan He <baoquan.he@linux.dev>
Cc: Barry Song <baohua@kernel.org>
Cc: <stable@vger.kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

 mm/swapfile.c |    6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)
---
 mm/swapfile.c |    6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -3126,7 +3126,7 @@ static int swap_show(struct seq_file *sw
 		return 0;
 	}
 
-	bytes = K(si->pages);
+	bytes = K((unsigned long)si->pages);
 	inuse = K(swap_usage_in_pages(si));
 
 	file = si->swap_file;
@@ -3683,8 +3683,8 @@ SYSCALL_DEFINE2(swapon, const char __use
 		prio = swap_flags & SWAP_FLAG_PRIO_MASK;
 	enable_swap_info(si, prio, swap_map, cluster_info, zeromap);
 
-	pr_info("Adding %uk swap on %s.  Priority:%d extents:%d across:%lluk %s%s%s%s\n",
-		K(si->pages), name->name, si->prio, nr_extents,
+	pr_info("Adding %luk swap on %s.  Priority:%d extents:%d across:%lluk %s%s%s%s\n",
+		K((unsigned long)si->pages), name->name, si->prio, nr_extents,
 		K((unsigned long long)span),
 		(si->flags & SWP_SOLIDSTATE) ? "SS" : "",
 		(si->flags & SWP_DISCARDABLE) ? "D" : "",


