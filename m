Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435585;
	b=P8xgtYKfnWCOGmGg5lCw2//sDuFrkQkuGFs2isDgt01969Rk+Mdpkc3VU1Q5j1LOyl2U
	 4nNyWJMOWVUhh6/0je92s5ZXHyWmYv4PA2AXeA7feyzyJXMZUpE/PMmIOjHtZhti0eq1O
	 sTVCkoHJ6UQpgIqKEd1XFG9V5FkdshjOSKO/+sSzEV5ZYH6/1iigz0iztCUY16f8ORmAy
	 eG+UGX5VvR221Uk2w8uVqyK4+APBY38M7F9pdSKt7YIQ53lTMkUIxEflzXAomN/3LXiXX
	 ICX9fcsJRJNZOqcpojd0O9B0FTlqXY3AmMn4WMXFP1HRhbdzl3gZP2qtkWMiliTlGIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435585;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/DEFjl4l5S7G0SvxbLsP9hlGQFu353WUqnbIQ709CfI=;
	b=oe23/z/kzupE/I6lwu6fNnJmPcAGjo4VKCRBwpWr6oltqE+0XUF/rb4fJiYLlMdyJKWD
	 I6KggU0mHGlWr+vDFGI8Pf87e5kQ8LZWI3Fa8f0Lt/BBG0QkeKJmBggH6LUR1BPLtNAMD
	 heIxO27V/njCeg/UGCQnKXhibD+5XGk8Kz2JZettcPElJ62ZyYxy7KRLlve+5xSHzGwsc
	 2b5RNN5zRdKQH8lDjvmVBtVFwEzkFwOglBvVP0iFou8+Om7ZDGsrgYuFlICw12ZZvhycX
	 KydQnlfDPJvLo1RYDyVy7P+UrvspraQaiov2QwTgFNxGbvgkmCWR5pNe+xoyAp9LsjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=E7AoGyt9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1615D606A31D;
	Wed, 16 Dec 2026 15:39:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=E7AoGyt9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 693341F00936;
	Wed, 16 Dec 2026 15:39:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435584;
	bh=/DEFjl4l5S7G0SvxbLsP9hlGQFu353WUqnbIQ709CfI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=E7AoGyt9hZQKh2ALbx0gEZjNb0itdvgayeUcESjNyggs7vtoXXmlQnuTDiKPCbHve
	 NHQXAbf6Lclr8rgyNbu62GGP+qdQjBBKUrObeXiHyJ1uGcjn45p0+t1DqjIfJVNep8
	 3aPBD4IwT0NpxxY3CGC6ui1B0CJFQ9OSKJCYkG2c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ingo Rohloff <ingo.rohloff@lauterbach.com>,
	stable <stable@kernel.org>,
	Neill Kapron <nkapron@google.com>,
	Hongyu Xie <xiehongyu1@kylinos.cn>
Subject: [PATCH 7.3 0753/1124] usb: gadget: f_fs: Fix mmgrab()/mmdrop() balance.
Date: Wed, 16 Dec 2026 15:48:14 +0100
Message-ID: <20261216145401.655208291@linuxfoundation.org>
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
@@ -884,8 +884,8 @@ static void ffs_user_copy_worker(struct
 		} else {
 			ret = -EFAULT;
 		}
-		mmdrop(io_data->mm);
 	}
+	mmdrop(io_data->mm);
 
 	io_data->kiocb->ki_complete(io_data->kiocb, ret);
 


