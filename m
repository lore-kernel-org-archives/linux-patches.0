Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521675;
	b=deQUEusHymveHBR4z0oPVklEvA3Z40eRuvv8Z2O25xIroG+3gthPeqvIWmC1hHABItRw
	 DB6niimwdKgqrxHjw1+tNJpvy1+W+KMV/uAnV2x22gWk95uicFUJ4Un2DEHSiISmvYZnf
	 9BUDihLRrYyUn0fzGSj6FkAg9IiZhX1cnBBCF0a1k96m9RpgKutb3Ydjf29m7nbS0714C
	 t47rdKqiJnZS/b80dU6ouxkJygB5j0aiWrkYosuZL2SgPaqozCqEVVHX3Z+gwD9qhEs9q
	 F/Dloa4v9pD8vXxDWcrpb1oT+6vWHSNcMkvDKCELdE44SKBjgOU6g1GoeCBxVgNHUOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521675;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=OsMLqvJE7/bLlSgMxZ2R+JTsJbtDk0QHczbHmqJd9Uc=;
	b=38vbtXqK+yXhGL5LsnclXnDII4t3AZSG6UAsASnyO1w4XV4JwPT5kjFs1F1o2Iofame3
	 cH1k5SdVN0L8nxXx1QwB33Gl9qwHlE/jIuId/GPuk48S1B8UvIo2n/cNSUd9qwZfOc3AG
	 m3FordRRdVpIGY1X8rsfGRrjlH3mq1P/E3XOJkckcJxyJ1ECY4mSzJrkY2NXB7+tCtjjr
	 53RV5NZ95/je15HHy3QZGBDLUnWHFps5+52dhTxVJNCTneopfnmwRlOMnO4D7AcF73FMR
	 dpbMvQvda4yQQnkCPLZDh+z9M/GPSHHithXJQVyc2GirzTkdPz8MUhuHKomSe0dtyyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GvqecVBY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8D78606A333;
	Thu, 17 Dec 2026 15:34:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GvqecVBY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB89B1F000DA;
	Thu, 17 Dec 2026 15:34:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797521675;
	bh=OsMLqvJE7/bLlSgMxZ2R+JTsJbtDk0QHczbHmqJd9Uc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GvqecVBYh2v9LRYDONlPIhQbf59JyZ5GBZNSQeocKvivbuvrdPKE/r+PjgdHaI+YN
	 idAQlQQaM1UBlyq7tCeeAC2djZ74PMCEZ4AJmrliwqryLQpr2TJahhQU3TdR0XCOSz
	 CQium6dGhvxZm9VJkfeIPCvEZOG+r8oTq5cOA4eU=
Date: Thu, 17 Dec 2026 16:34:22 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Miguel Ojeda <ojeda@kernel.org>
Cc: aliceryhl@google.com, patches@lists.linux.dev, sashiko-bot@kernel.org,
	stable@kernel.org, stable@vger.kernel.org,
	Arve =?iso-8859-1?B?SGr4bm5lduVn?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	Carlos Llamas <cmllamas@google.com>
Subject: Re: [PATCH 6.18.y] rust_binder: validate handle in
 get_node_info_from_ref()
Message-ID: <2026121713-reconfirm-tasty-b266@gregkh>
References: <20261216145338.759917526@linuxfoundation.org>
 <20261217094940.33227-1-ojeda@kernel.org>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217094940.33227-1-ojeda@kernel.org>

On Thu, Dec 17, 2026 at 10:49:40AM +0100, Miguel Ojeda wrote:
> From: Alice Ryhl <aliceryhl@google.com>
> 
> commit f19e5829337a6fe5a7628581c70318997d82360d upstream.
> 
> When servicing BINDER_GET_NODE_INFO_FOR_REF, get_node_info_from_ref()
> returns ENOENT for unknown handles and succeeds on handles that only
> hold a weak reference. This diverges from C Binder, which requires a
> strong reference and returns EINVAL in both cases. Thus, return EINVAL
> for unknown or weak-only handles in get_node_info_from_ref().
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-756a00e6-8404-4b56-badf-e15ba0bd93a3
> Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
> Cc: stable <stable@kernel.org>
> Signed-off-by: Alice Ryhl <aliceryhl@google.com>
> Link: https://patch.msgid.link/20261126-binder-node-info-ref-v1-1-efbc97174846@google.com
> Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
> [ Replaced `binder_debug!` with `pr_warn!` since 6.18.y does not have
>   mainline commit 2847d9ab088b ("rust_binder: Add dynamic debug logging
>   mask"). - Miguel ]
> Signed-off-by: Miguel Ojeda <ojeda@kernel.org>
> ---
> This is meant to replace the one in 6.18.69-rc1.
> 
>  drivers/android/binder/process.rs | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/android/binder/process.rs b/drivers/android/binder/process.rs
> index 7e2e8427c5fa..b2e6c75bbdaa 100644
> --- a/drivers/android/binder/process.rs
> +++ b/drivers/android/binder/process.rs
> @@ -1169,8 +1169,12 @@ fn get_node_info_from_ref(&self, data: UserSlice) -> Result {
> 
>          {
>              let mut node_refs = self.node_refs.lock();
> -            let node_info = node_refs.by_handle.get_mut(&out.handle).ok_or(ENOENT)?;
> +            let node_info = node_refs.by_handle.get_mut(&out.handle).ok_or(EINVAL)?;
>              let node_ref = node_info.node_ref();
> +            if node_ref.get_count().0 == 0 {
> +                pr_warn!("tried to use weak ref as strong ref\n");
> +                return Err(EINVAL);
> +            }
>              let owner_inner = node_ref.node.owner.inner.lock();
>              node_ref.node.populate_counts(&mut out, &owner_inner);
>          }
> --
> 2.56.1
> 

Now replaced, thanks!

greg k-h
