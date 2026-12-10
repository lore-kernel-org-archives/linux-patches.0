Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914419;
	b=kjm4AdrS0bgXhARbelTZziteoDdixZoITGlRlKw7sYn6+KIee8VCTPJO1y+PyxYnZILC
	 deLUbJ3jrMauAzm5AK02UetC3w1hP6IneCTe8VZj4fLNLYvwpE3B9EWQYifrHYmV2ueaD
	 kFx+bpqndverARpmkdcwY5jbjzqBdzL1WozzkGq+tJ5CxX48WUMeH0zZBZenKxg+Nrcdm
	 ZlJp2hvvwxKtdCMg3V8N2n1cfwhx7HigdhEtDx9y1NtiskZMlwdq/giS5AWdAJ4En5Cdv
	 0IeoWvWZXPMl1k/zQZxFUxfQTCdY0ppCHTQJseuXAchnH+3a01A61TKJR1x9XA2f0zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914419;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D4OuD3r81RAIqmnH8UkSvGwWhGbPMGx087w0kaGSjvU=;
	b=NTMkS0F8gpP3yNakuH1Zg9X/l5V3FuwMko2LcqGbII65Lws9uF1DP0i3qUcL741mi1IS
	 YW/QJY1b2ZQ77v45ZLdKI+4sYMfXxE5HkoFeUmIAAS1SICk2JxSlWvjhIBs9muIUOLbk2
	 tj7cgceHhI9dxjc6rIOYJDAec0kpVeZW8tqN9A6VGfL8mdREDNJH2J4REob/of/Wnzs3A
	 xW5miKVQrt5C2duAJsSj4zG0T9+gslzbGX5WZCyHdxDx4DgGmiGEcXkUoC//a4Kf9ngHQ
	 pMGFr+QqhsZDn4GaKME5B9dtli/DxAfUYSlymrNkooEeXpUAAx7yT9s5yLYNttkK3Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Nz6/OKx+";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6788606A31A;
	Thu, 10 Dec 2026 14:53:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Nz6/OKx+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43F511F0092B;
	Thu, 10 Dec 2026 14:53:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914418;
	bh=D4OuD3r81RAIqmnH8UkSvGwWhGbPMGx087w0kaGSjvU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Nz6/OKx+43NJVk3pjcwKLWITM7cmtP4ul6VsNc04X9fUexHhuLhEcP184YJ9w0J/v
	 nRV1eLzfH85dHU3jGYsN7WPYQjgQz8+MNq/tAALgIUbOoPwOCuT3XYF9s4ZRnaVXkh
	 si9xBBI5p3S0mSxkn30vHHPJyhTfWaKUSXK/bong=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Avi Weiss <thnkslprpt@gmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 260/592] bpf: Prevent reopening BPF token inodes
Date: Thu, 10 Dec 2026 14:35:31 +0100
Message-ID: <20261210134039.091938866@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Avi Weiss <thnkslprpt@gmail.com>

[ Upstream commit 290165095b08c2245d751f9d4a188b5e602c2bb2 ]

bpf_token_create() assigns bpf_token_fops to the inode,
but initializes private_data only on the original token
file. Reopening the token through /proc/self/fd/N creates
another file with the same operations and NULL
private_data. Reading its fdinfo or using it as a BPF
token can dereference the NULL pointer.

Keep the inode's default file operations so fresh opens
fail with -ENXIO. The original token file continues to use
bpf_token_fops, while duplicated and transferred token
descriptors remain valid.

Reproduced on x86-64 using virtme-ng. The fresh open
succeeded before the change and returned -ENXIO afterward.
Also tested all three ordinary open modes, O_PATH,
dup(), SCM_RIGHTS and token FD lifetime.

Fixes: 35f96de04127 ("bpf: Introduce BPF token object")
Signed-off-by: Avi Weiss <thnkslprpt@gmail.com>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261115082641.131459-1-thnkslprpt@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/token.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/kernel/bpf/token.c b/kernel/bpf/token.c
index 26057aa135039..1951507775af5 100644
--- a/kernel/bpf/token.c
+++ b/kernel/bpf/token.c
@@ -163,7 +163,6 @@ int bpf_token_create(union bpf_attr *attr)
 		return PTR_ERR(inode);
 
 	inode->i_op = &bpf_token_iops;
-	inode->i_fop = &bpf_token_fops;
 	clear_nlink(inode); /* make sure it is unlinked */
 
 	file = alloc_file_pseudo(inode, path.mnt, BPF_TOKEN_INODE_NAME, O_RDWR, &bpf_token_fops);
-- 
2.53.0



