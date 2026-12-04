Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385402;
	b=XeBeSHc2txym3En5XYMIg83dt6XoVEZxdVwpZO2HoeV09mp0CIV2az1w99wil32//4Xv
	 ZL1H8PvO0aPc6sH85sSxnXn0ekM5QTIuBB9J0+0l53U1V+c108uAvtqcYgeLIx53fbHmR
	 HKB6Xh8kbSEHr6baGeqoTINSJtPAY8tEfajPLfW4dYWj/YF8p9AjY1cVlz2XWtk9Xm0Ii
	 SkaPs/Sc4a+jSkkzE7jmUGsQPiHeI9bPM9pIrXKRJdISlRhuS05o2HnkOqkuqYueGpVjf
	 p7gsnTJ6Ky6hoRAN0ISd9PwcXFce8D9Iie/RE+lLtTeHtdBcVGJtil6zZWsAFR6ZWfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385402;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vZZWyGO0Yb8SY051/c9vYmojzclShqBkDlgvDGm0YDQ=;
	b=OSX9am14s/5AntOzYLYbz2WLCNlBwm6Lfddroqeerht3jzB5BH2KzTkytiyjBtpeB8JW
	 vJILYXaX8lOdOwycKlM69iDNmdi8rJpnADgXwKclCi9dipptK1aasnZWEQiA/7OJyRLEe
	 yG5/H3GXJ4Knl7ou348cdgi05lq+fqSTzXoST3j3GNyOgeD/2IN86sQOaf+NopomOz3mj
	 LBgfaKRNpyf4QQBdEWO8VqFrrJ8zU9J/UBph00ElDLRNjtdta6Z5YizSk/QRRfys8IRi0
	 pyKDvw3RoS4h1SJ7N4DxV2ElM9h4Mt6Sf+1ThdGO7inqxiF0razm8R4RAuDhDBa7cRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0ml4aIhG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EE4B606A322;
	Fri,  4 Dec 2026 11:56:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0ml4aIhG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAB321F000C2;
	Fri,  4 Dec 2026 11:56:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385402;
	bh=vZZWyGO0Yb8SY051/c9vYmojzclShqBkDlgvDGm0YDQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0ml4aIhGOcDvkKhzObo8h2koxD8hjQ23RLNQ1D9U6l5ajglr7o1HIUJoy+CdM1Xa7
	 EL46kcwx28p/ZPHQv2val3GTyp6Kw/LZBbEfxVb5lc7cf+WtVmfs7yuhdwNbJh1Yy7
	 5/wUIjuvewXeWArDe2UmC9yG7uUROcLrzODUcFrQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Cheng Yongkang <teel4res@gmail.com>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>
Subject: [PATCH 6.6 0540/1167] fs/proc: fix the write length returned by proc_sys_call_handler()
Date: Fri,  4 Dec 2026 18:59:27 +0900
Message-ID: <20261204100716.121917672@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Cheng Yongkang <teel4res@gmail.com>

commit fbdc020ee1b82079102e493aaa7200de5f497a38 upstream.

proc_sys_call_handler() reads the write length from iov_iter_count() and
copies that many bytes from the iterator into kbuf.  A cgroup/sysctl BPF
program can replace the new value through bpf_sysctl_set_new_value() and
update count to the length of the replacement value.  The handler then
returns that adjusted count as the number of bytes written, even though
the iterator originally held a different number of bytes.

If the replacement value is longer than the original input, ->write_iter()
reports more bytes than the iterator held.  splice(2) passes that value to
iter_file_splice_write(), which subtracts it from the pipe length and
walks past the pipe head:

  Splice Exceeded! ret=7 tot=1 left=0
  Oops: general protection fault
  RIP: 0010:iter_file_splice_write+0xb6f/0x1170

The write path consumes at most the original iterator length in
copy_from_iter_full() before the BPF hook runs.  Return the smaller of the
adjusted and original counts on the write path, so an expanded BPF value
cannot exceed the iterator while a handler that reports a shorter parsed
length still produces a short write.  The read path keeps using the
adjusted count for copy_to_iter().

Fixes: 4e63acdff864 ("bpf: Introduce bpf_sysctl_{get,set}_new_value helpers")
Cc: stable@vger.kernel.org
Signed-off-by: Cheng Yongkang <teel4res@gmail.com>
Link: https://patch.msgid.link/179328314073.648427.7892850166511253762@gmail.com
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/proc/proc_sysctl.c |    5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

--- a/fs/proc/proc_sysctl.c
+++ b/fs/proc/proc_sysctl.c
@@ -556,6 +556,8 @@ static ssize_t proc_sys_call_handler(str
 	struct ctl_table_header *head = grab_header(inode);
 	struct ctl_table *table = PROC_I(inode)->sysctl_entry;
 	size_t count = iov_iter_count(iter);
+	/* ->write_iter() must never report more than the iterator held */
+	size_t orig_count = count;
 	char *kbuf;
 	ssize_t error;
 
@@ -606,7 +608,8 @@ static ssize_t proc_sys_call_handler(str
 			goto out_free_buf;
 	}
 
-	error = count;
+	/* the write path consumed at most the original iterator length */
+	error = write ? min(count, orig_count) : count;
 out_free_buf:
 	kvfree(kbuf);
 out:


