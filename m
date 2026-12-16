Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445344;
	b=xi/18R11fIMuDP8BT2XA3F/fYw8YIZQRYEihWlBQ45wiUImI+sfy7dFW0WsgTI4FnuI2
	 XuqWyLhiPFoorUZ9b5AguxKS6rgHiJ+huRIyGLnc3Y78ZhqGnk7F4YObcj1EJ5JrggPMo
	 9F93bMffXC1oY3d76lZqZHn9N641ZyFEMgu+HKHTOrT6wmDQ1fkvET0wt/XscK2vaB6YX
	 vkQhZK/QA5V0l0ai8eE2nOCwzb9utExshPh8n4koo7M7BVdJ4AqpZSRngyNSrT/409S4+
	 lVNktr6QnncVpjKBNvpKN2/5eANbdLDK+cAUFCgbSwBDN5bdpTnZN3nDtgkTdXdey9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445344;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IaJUwPwSSevFXg/nbtd2cNW5DkgpYaUsDjMYcBw/wJA=;
	b=h/1zmZ9QsxdEEQELKhVW49isir+LCmlOy4c43XGZeMG1I70cJpNOXUQ/IYa94HQcWNl9
	 lds2a9Zku7V+jthLXOSNyX0gbHgoUEPZbCRzD8zU2gPSDo7OvASq9731ne560V2XvXLb2
	 EuCFUybBypOGECgvdkRoXW7uEp9hwMdjjBRDZtSlQBPxxzIXlARnJxBws6I6tB1+LDz6b
	 9UEfUxKqu930I/QBe+l8LyCBAhoZGxv7xsrGwT2GwYY0tL6iZzv6mz4vCwrUgwrJP9le8
	 gRJ/m3Prtxxsl0Fevi/yWI9+rMuY0cLbwp5KlHZJqDiiiwCYqurER22AfZaQPtOwP4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dlq4knph;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42D89606A31D;
	Wed, 16 Dec 2026 18:22:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dlq4knph
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94EB71F00936;
	Wed, 16 Dec 2026 18:22:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445344;
	bh=IaJUwPwSSevFXg/nbtd2cNW5DkgpYaUsDjMYcBw/wJA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dlq4knphp2YKic3rG4TZiNG5AGS0qUzx9AcnEaQ0ICnlT8/7bTHQt38aZuXhFRdcX
	 c844+UXtvrNpq0PLidz/AcSSoKRh7Bpcwmm7BuViVJQ2l48q/mXxAEEvv7YhxQwk54
	 hwPsVkFviZmjMqgplsMZbDr1+PQLMSc2DyYRLaQY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ingo Rohloff <ingo.rohloff@lauterbach.com>,
	stable <stable@kernel.org>,
	Neill Kapron <nkapron@google.com>,
	Hongyu Xie <xiehongyu1@kylinos.cn>
Subject: [PATCH 6.1 427/540] usb: gadget: f_fs: Fix mmgrab()/mmdrop() balance.
Date: Wed, 16 Dec 2026 15:51:24 +0100
Message-ID: <20261216145258.098273637@linuxfoundation.org>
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
@@ -848,8 +848,8 @@ static void ffs_user_copy_worker(struct
 		} else {
 			ret = -EFAULT;
 		}
-		mmdrop(io_data->mm);
 	}
+	mmdrop(io_data->mm);
 
 	io_data->kiocb->ki_complete(io_data->kiocb, ret);
 


