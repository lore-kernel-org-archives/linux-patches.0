Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441829;
	b=WQsXU00Ig53nD1Heb+An7Y2GFL/wuwdYRD0c7b0NZIzlVzqJkyN2hHIv3Wq9ZdR3VE7X
	 VrUzE0L5TN3MTIcUgvaOyxtt5Ypv0DR0Wv5e+Lqe09Rj8lw1GRkaz3G/jt1A0cQSiorRq
	 EkEOOJPWi9LmXWafOAh8Ndx13Wq/yPUNHZtd98TMxpZs5lGussusv0Epkikc3UzlVAm61
	 nYTZZ7Ji8Bcnq+WJ2QaT9A5iPFvB6k8ZsEIUkjdqhUvLLC3FDftfKZMOl0VHk8Vu0tm8j
	 cdvfw1rPmCH/pfnmFV52yBSWt+PWnkfk8iNkJjMRi3CCEHtHCF9XOwyua2csX0yX25w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441829;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NDK89qZHV9SAFrzvxhj1q5w+FYeJuNF/4fdnzZhQmcw=;
	b=t5NtSgRjEMH8jFuACOFaHpSKvZMoOAf3mhO+NB/s3ujDfbJ2tZYxjOznn0YG/YdTIHZO
	 r9cCrR5ZIq+Ra4fvzBZki5MjlikOjNSUUuw2T7R2aeibIS5oYvV6cs/R+6RxFX1M9CGM4
	 EK13Bb8ZxmiFaNme5Qo1FFPJl/NPJKT0OXows1VrH5jxrd76iZR56Par7B+SPTb7NOTeq
	 sMlOb42k4AU2x0Cz+Qp+VbZJLrU3j7w3XiCkPJHHFhuVOK3yCNl5AnwxoEZA9kMYav0yO
	 hQTuS1GLjhmLwa9BVXpND9BlcgVUvT248sGdZ2WXa9/Yb+G4kJf3J1YWMgXhWpDyQ/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eoQp+x27;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90C05606A322;
	Wed, 16 Dec 2026 17:23:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eoQp+x27
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E60201F01562;
	Wed, 16 Dec 2026 17:23:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441829;
	bh=NDK89qZHV9SAFrzvxhj1q5w+FYeJuNF/4fdnzZhQmcw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eoQp+x27gJXeht/w0VD3ZMR8l6kbKZ6IgaIpcGdVWf9roH2b9gzpnxqGrO+rlGoaS
	 vCkAL+M8JlRH2NI8coo0nFQA+pAQpcQJUtJT0yfe08ZhVlpnAW1gAOfxsrOMyB0tCQ
	 7ed9z9vytFF3hxzTcGOK1Qfc+qIIga5+E0q+YdJE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ingo Rohloff <ingo.rohloff@lauterbach.com>,
	stable <stable@kernel.org>,
	Neill Kapron <nkapron@google.com>,
	Hongyu Xie <xiehongyu1@kylinos.cn>
Subject: [PATCH 6.12 565/747] usb: gadget: f_fs: Fix mmgrab()/mmdrop() balance.
Date: Wed, 16 Dec 2026 15:50:35 +0100
Message-ID: <20261216145320.970847127@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Ingo Rohloff <ingo.rohloff@lauterbach.com>

commit 101813b8015a53f0e7d118f4e201ec368e7902fa upstream.

This fixes commit 5eb5c72c72fe ("USB: gadget: ffs: fix mm lifetime
handling").  The problem is that the previous patch calls mmgrab() for
reads and writes, but it only calls mmdrop() for reads.  So with each
completed async IO write (via an USB IN endpoint) the number of mm_count
increases.

Signed-off-by: Ingo Rohloff <ingo.rohloff@lauterbach.com>
Link: https://lore.kernel.org/r/20260901120908.14386-4-ingo.rohloff@lauterbach.com
Fixes: 5eb5c72c72fe ("USB: gadget: ffs: fix mm lifetime handling")
Cc: stable <stable@kernel.org>
Acked-by: Neill Kapron <nkapron@google.com>
Reviewed-by: Hongyu Xie <xiehongyu1@kylinos.cn>
Reviewed-by: Neill Kapron <nkapron@google.com>
Link: https://patch.msgid.link/20261109103714.4000-1-ingo.rohloff@lauterbach.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/gadget/function/f_fs.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/usb/gadget/function/f_fs.c
+++ b/drivers/usb/gadget/function/f_fs.c
@@ -883,8 +883,8 @@ static void ffs_user_copy_worker(struct
 		} else {
 			ret = -EFAULT;
 		}
-		mmdrop(io_data->mm);
 	}
+	mmdrop(io_data->mm);
 
 	io_data->kiocb->ki_complete(io_data->kiocb, ret);
 


